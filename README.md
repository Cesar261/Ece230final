# Ece230final
Cesar Garcia, and Rafael Jacobo

summary 

the finals project was based on creating a Stopwatch and a countdown timer as well with the use of a universal Reset button for the board. We ended up using switches 15-10 to load the countdown timer from 60-0 and our stopwatch from 0-60. 

for resetting only one side you would use a 1-to-2 Demux Since stopwatch and timer already have independent rst ports you only edit top.v. A 1-to-2 demultiplexer uses mode (sw[0]) to route btnC only to the active counter while keeping the other at 0:// 1-to-2 Demux in top.v
