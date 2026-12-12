within DCDC.H_Bridge.Components;
block UnipolarPWM
  extends Modelica.Blocks.Icons.DiscreteBlock;
  parameter SI.Frequency fSw "Switching frequency";
  Modelica.Blocks.Interfaces.RealInput u
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  Modelica.Blocks.Interfaces.BooleanOutput fireL "Left leg"
    annotation (Placement(transformation(extent={{100,50},{120,70}})));
  Modelica.Blocks.Interfaces.BooleanOutput fireR "Right leg"
    annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
  Modelica.Blocks.Sources.Trapezoid carrier(
    amplitude=1,
    rising=0.5/fSw,
    width=0,
    falling=0.5/fSw,
    period=1/fSw)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        origin={-70,-80},
        rotation=0)));
  Modelica.Blocks.Discrete.Sampler sampler(samplePeriod=1/fSw)    annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={-70,0},
        rotation=0)));
  Modelica.Blocks.Logical.Greater greaterL
    annotation (Placement(transformation(extent={{60,50},{80,70}})));
  Modelica.Blocks.Logical.Greater greaterR
    annotation (Placement(transformation(extent={{60,-70},{80,-50}})));
  Modelica.Blocks.Math.Add add1(k1=0.5, k2=0.5)
    annotation (Placement(transformation(extent={{-40,-10},{-20,10}})));
  Modelica.Blocks.Math.Add         add2(k1=-1, k2=+1)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={0,-40},
        rotation=270)));
  Modelica.Blocks.Sources.Constant one(k=1) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={-50,-40},
        rotation=90)));
equation
  connect(u, sampler.u)
    annotation (Line(points={{-120,0},{-82,0}}, color={0,0,127}));
  connect(greaterR.y, fireR)
    annotation (Line(points={{81,-60},{110,-60}}, color={255,0,255}));
  connect(greaterL.y, fireL)
    annotation (Line(points={{81,60},{110,60}}, color={255,0,255}));
  connect(carrier.y, greaterR.u2) annotation (Line(points={{-59,-80},{40,
          -80},{40,-68},{58,-68}}, color={0,0,127}));
  connect(carrier.y, greaterL.u2) annotation (Line(points={{-59,-80},{40,
          -80},{40,52},{58,52}}, color={0,0,127}));
  connect(add1.y, greaterL.u1) annotation (Line(points={{-19,0},{0,0},{0,
          60},{58,60}}, color={0,0,127}));
  connect(add2.y, greaterR.u1) annotation (Line(points={{0,-51},{0,-60},{
          58,-60}}, color={0,0,127}));
  connect(add1.y, add2.u1)
    annotation (Line(points={{-19,0},{6,0},{6,-28}}, color={0,0,127}));
  connect(sampler.y, add1.u1) annotation (Line(points={{-59,0},{-50,0},{
          -50,6},{-42,6}}, color={0,0,127}));
  connect(one.y, add1.u2) annotation (Line(points={{-50,-29},{-50,-6},{
          -42,-6}}, color={0,0,127}));
  connect(one.y, add2.u2) annotation (Line(points={{-50,-29},{-50,-20},{
          -6,-20},{-6,-28}}, color={0,0,127}));
  annotation (Icon(graphics={
        Line(
          points={{-100,0},{0,0}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled}),
        Line(points={{20,-20},{20,20},{40,20},{40,-20},{60,-20},{60,20},{80,20},
              {80,-20}}, color={255,0,255}),
        Line(points={{-90,-40},{-70,40},{-50,-40},{-30,40},{-10,-40}}, color={28,
              108,200}),
        Line(points={{-90,40},{-70,-40},{-50,40},{-30,-40},{-10,40}}, color={28,
              108,200})}), Documentation(info="<html>
<p>
This is an unipolar double intersective pulse width modulation for H-bridges:<br>
Separate booelan fire signals of left and right branch, resulting to 3 voltage levels (+V<sub>in</sub>, 0, -V<sub>in</sub>) 
are derived from the duty cycle at the input. This results in 
a (virtual) doubling of switching frequency, i.e. a reduction of current ripple.
</p>
</html>"));
end UnipolarPWM;
