* Ex 06 - 1-bit Full Adder, 28-transistor mirror adder
*   COUT = AB + Cin(A+B)      SUM = ABC + COUT'(A+B+C)
.option post
.param supply=1.8
* generic 180 nm level-1 models (replace with the PDK .lib include in the lab)
.model nmos1 nmos level=1 vto=0.45  kp=170u lambda=0.05 gamma=0.4 phi=0.8
.model pmos1 pmos level=1 vto=-0.45 kp=60u  lambda=0.05 gamma=0.4 phi=0.8

vdd vdd 0 'supply'
va a 0 pulse(0 'supply' 40n 100p 100p 40n 80n)
vb b 0 pulse(0 'supply' 20n 100p 100p 20n 40n)
vc c 0 pulse(0 'supply' 10n 100p 100p 10n 20n)

* ---- carry stage : cb = COUT' ----
mn1 cb a n1 0 nmos1 w=2u l=0.18u
mn2 n1 b 0  0 nmos1 w=2u l=0.18u
mn3 cb c n2 0 nmos1 w=2u l=0.18u
mn4 n2 a 0  0 nmos1 w=2u l=0.18u
mn5 n2 b 0  0 nmos1 w=2u l=0.18u
mp1 cb a p1  vdd pmos1 w=4u l=0.18u
mp2 p1 b vdd vdd pmos1 w=4u l=0.18u
mp3 cb c p2  vdd pmos1 w=4u l=0.18u
mp4 p2 a vdd vdd pmos1 w=4u l=0.18u
mp5 p2 b vdd vdd pmos1 w=4u l=0.18u

* ---- sum stage : sb = SUM' ----
mn6  sb a  n3 0 nmos1 w=3u l=0.18u
mn7  n3 b  n4 0 nmos1 w=3u l=0.18u
mn8  n4 c  0  0 nmos1 w=3u l=0.18u
mn9  sb cb n5 0 nmos1 w=2u l=0.18u
mn10 n5 a  0  0 nmos1 w=2u l=0.18u
mn11 n5 b  0  0 nmos1 w=2u l=0.18u
mn12 n5 c  0  0 nmos1 w=2u l=0.18u
mp6  sb a  p3  vdd pmos1 w=6u l=0.18u
mp7  p3 b  p4  vdd pmos1 w=6u l=0.18u
mp8  p4 c  vdd vdd pmos1 w=6u l=0.18u
mp9  sb cb p5  vdd pmos1 w=4u l=0.18u
mp10 p5 a  vdd vdd pmos1 w=4u l=0.18u
mp11 p5 b  vdd vdd pmos1 w=4u l=0.18u
mp12 p5 c  vdd vdd pmos1 w=4u l=0.18u

* ---- output inverters ----
mps sum  sb vdd vdd pmos1 w=2u l=0.18u
mns sum  sb 0   0   nmos1 w=1u l=0.18u
mpc cout cb vdd vdd pmos1 w=2u l=0.18u
mnc cout cb 0   0   nmos1 w=1u l=0.18u
cls sum  0 10f
clc cout 0 10f

.tran 10p 80n
.probe v(a) v(b) v(c) v(sum) v(cout)
.end
