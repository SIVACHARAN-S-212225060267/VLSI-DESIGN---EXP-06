* Ex 06 - 1-bit CMOS mirror Full Adder : SUM = A^B^Cin , COUT = AB + Cin(A+B)
.include models.inc
.param VDD=1.8 Wn=0.9u Wp=1.8u L=0.18u
Vdd vdd 0 DC {VDD}
Vci ci 0 PULSE(0 {VDD} 10n 0.1n 0.1n 9.9n 20n)
Vb  b  0 PULSE(0 {VDD} 20n 0.1n 0.1n 19.9n 40n)
Va  a  0 PULSE(0 {VDD} 40n 0.1n 0.1n 39.9n 80n)
* ---- carry stage : CoB = NOT(A.B + Cin.(A+B)) ----
Mnc1 cob a n1 0 NMOS180 W={2*Wn} L={L}
Mnc2 n1 b 0 0 NMOS180 W={2*Wn} L={L}
Mnc3 cob ci n2 0 NMOS180 W={2*Wn} L={L}
Mnc4 n2 a 0 0 NMOS180 W={2*Wn} L={L}
Mnc5 n2 b 0 0 NMOS180 W={2*Wn} L={L}
Mpc1 cob a p1 vdd PMOS180 W={4*Wp} L={L}
Mpc2 p1 b vdd vdd PMOS180 W={4*Wp} L={L}
Mpc3 cob ci p2 vdd PMOS180 W={4*Wp} L={L}
Mpc4 p2 a vdd vdd PMOS180 W={4*Wp} L={L}
Mpc5 p2 b vdd vdd PMOS180 W={4*Wp} L={L}
* ---- sum stage : SB = NOT(A.B.Cin + CoB.(A+B+Cin)) ----
Mns1 sb a n3 0 NMOS180 W={3*Wn} L={L}
Mns2 n3 b n4 0 NMOS180 W={3*Wn} L={L}
Mns3 n4 ci 0 0 NMOS180 W={3*Wn} L={L}
Mns4 sb cob n5 0 NMOS180 W={3*Wn} L={L}
Mns5 n5 a 0 0 NMOS180 W={3*Wn} L={L}
Mns6 n5 b 0 0 NMOS180 W={3*Wn} L={L}
Mns7 n5 ci 0 0 NMOS180 W={3*Wn} L={L}
Mps1 sb a p3 vdd PMOS180 W={6*Wp} L={L}
Mps2 p3 b p4 vdd PMOS180 W={6*Wp} L={L}
Mps3 p4 ci vdd vdd PMOS180 W={6*Wp} L={L}
Mps4 sb cob p5 vdd PMOS180 W={6*Wp} L={L}
Mps5 p5 a vdd vdd PMOS180 W={6*Wp} L={L}
Mps6 p5 b vdd vdd PMOS180 W={6*Wp} L={L}
Mps7 p5 ci vdd vdd PMOS180 W={6*Wp} L={L}
* ---- output inverters ----
Mpo1 cout cob vdd vdd PMOS180 W={Wp} L={L}
Mno1 cout cob 0 0 NMOS180 W={Wn} L={L}
Mpo2 sum  sb  vdd vdd PMOS180 W={Wp} L={L}
Mno2 sum  sb  0 0 NMOS180 W={Wn} L={L}
Cs sum 0 20f
Cc cout 0 20f
Cob cob 0 5f
Csb sb 0 5f
.control
 set wr_singlescale
 tran 0.01n 80n
 wrdata tran.dat v(a) v(b) v(ci) v(sum) v(cout)
 quit
.endc
.end
