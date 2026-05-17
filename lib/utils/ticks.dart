const _epochTicks = 621356166100000000;
///https://tickstodatetime.azurewebsites.net/


///https://www.datetimetoticks-converter.com/
// const _epochTicks = 621355968000000000;
// const _epochTicks = 638258400000000000;        00:00:00
// const _epochTicks = 638259263990000000;        23:59:59
extension TicksOnDateTime on DateTime {
  int get ticks => this.microsecondsSinceEpoch * 10 + _epochTicks;
}

