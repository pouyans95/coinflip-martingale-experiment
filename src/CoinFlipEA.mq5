//+------------------------------------------------------------------+
//|                                                   CoinFlipEA.mq5 |
//|  Direction of every trade = coin flip (Buy / Sell)               |
//|  Same Seed => same Buy/Sell sequence every run                   |
//|  Optional martingale: double the lot after a loss,               |
//|  back to the base lot after a win                                |
//+------------------------------------------------------------------+
#property copyright "Pouyan Samimi"
#property version   "1.00"

#include <Trade\Trade.mqh>

input int    InpSeed       = 1;      // Seed
input bool   InpMartingale = true;   // Martingale (on/off)
input double InpLot        = 0.01;   // Base lot
input int    InpSLPoints   = 300;    // Stop loss (points)
input int    InpTPPoints   = 300;    // Take profit (points)

CTrade trade;
uint   rngState;              // state of the random generator
double currentLot;            // lot of the next trade
ulong  lastPositionId = 0;    // position we are waiting to close
bool   stopped        = false;

//+------------------------------------------------------------------+
//| Random sequence: fixed for a given Seed                          |
//+------------------------------------------------------------------+
void InitRandom(int seed)
  {
   rngState = (uint)seed * (uint)2654435761 + (uint)0x9E3779B9;
   if(rngState == 0)
      rngState = 1;
   for(int i = 0; i < 16; i++)
      NextRandom();
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
uint NextRandom()                       // Xorshift32
  {
   rngState ^= rngState << 13;
   rngState ^= rngState >> 17;
   rngState ^= rngState << 5;
   return rngState;
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CoinFlipIsBuy()                    // heads = Buy, tails = Sell
  {
   return (NextRandom() & (uint)0x80000000) != 0;
  }

//+------------------------------------------------------------------+
int OnInit()
  {
   InitRandom(InpSeed);
   currentLot = InpLot;
   return INIT_SUCCEEDED;
  }

//+------------------------------------------------------------------+
void OnTick()
  {
   if(stopped)
      return;

//--- a position is open: wait for SL or TP
   if(PositionsTotal() > 0)
      return;

//--- the last position just closed: set the next lot
   if(lastPositionId != 0)
     {
      UpdateLot();
      lastPositionId = 0;
     }

   OpenTrade();
  }

//+------------------------------------------------------------------+
//| Martingale: loss -> lot x2, win -> base lot                      |
//+------------------------------------------------------------------+
void UpdateLot()
  {
   double profit = 0;
   if(HistorySelectByPosition(lastPositionId))
      for(int i = 0; i < HistoryDealsTotal(); i++)
        {
         ulong deal = HistoryDealGetTicket(i);
         profit += HistoryDealGetDouble(deal, DEAL_PROFIT)
                   + HistoryDealGetDouble(deal, DEAL_SWAP)
                   + HistoryDealGetDouble(deal, DEAL_COMMISSION);
        }

   if(InpMartingale && profit < 0)
      currentLot = currentLot * 2;
   else
      currentLot = InpLot;
  }

//+------------------------------------------------------------------+
//| Open a trade in the coin-flip direction with fixed SL/TP         |
//+------------------------------------------------------------------+
void OpenTrade()
  {
   bool   isBuy = CoinFlipIsBuy();
   double lot   = NormalizeDouble(currentLot, 2);
   double price = isBuy ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                  : SymbolInfoDouble(_Symbol, SYMBOL_BID);

//--- not enough money for this lot: stop trading (no new deposit)
   double margin = 0;
   if(lot > SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX) ||
      !OrderCalcMargin(isBuy ? ORDER_TYPE_BUY : ORDER_TYPE_SELL, _Symbol, lot, price, margin) ||
      margin > AccountInfoDouble(ACCOUNT_MARGIN_FREE))
     {
      stopped = true;
      Print("Stopped: not enough margin for lot ", lot);
      return;
     }

   double sl = isBuy ? price - InpSLPoints * _Point : price + InpSLPoints * _Point;
   double tp = isBuy ? price + InpTPPoints * _Point : price - InpTPPoints * _Point;
   sl = NormalizeDouble(sl, _Digits);
   tp = NormalizeDouble(tp, _Digits);

   bool ok = isBuy ? trade.Buy(lot, _Symbol, price, sl, tp)
             : trade.Sell(lot, _Symbol, price, sl, tp);

   if(ok && PositionSelect(_Symbol))
      lastPositionId = PositionGetInteger(POSITION_IDENTIFIER);
  }
//+------------------------------------------------------------------+
