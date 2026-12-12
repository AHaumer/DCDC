within DCDC.Components;
block SwitchingPWM
  extends Modelica.Blocks.Icons.DiscreteBlock;
  parameter SI.Frequency fSw "Switching frequency";
  Modelica.Blocks.Discrete.Sampler sampler(samplePeriod=1/fSw)    annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={-50,0},
        rotation=0)));
  Modelica.Blocks.Sources.Trapezoid carrier(
    amplitude=1,
    rising=0.5/fSw,
    width=0,
    falling=0.5/fSw,
    period=1/fSw)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        origin={0,20},
        rotation=0)));
  Modelica.Blocks.Logical.Greater greater annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=0,
        origin={50,0})));
  Modelica.Blocks.Interfaces.RealInput u
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  Modelica.Blocks.Interfaces.BooleanOutput y
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
equation
  connect(greater.y, y)
    annotation (Line(points={{61,0},{110,0}}, color={255,0,255}));
  connect(u, sampler.u)
    annotation (Line(points={{-120,0},{-62,0}}, color={0,0,127}));
  connect(sampler.y, greater.u1)
    annotation (Line(points={{-39,0},{38,0}}, color={0,0,127}));
  connect(carrier.y, greater.u2) annotation (Line(points={{11,20},{20,20},
          {20,8},{38,8}}, color={0,0,127}));
  annotation (Icon(graphics={
        Line(
          points={{-100,0},{0,0}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled}),
        Line(points={{20,-20},{20,20},{40,20},{40,-20},{60,-20},{60,20},{80,20},
              {80,-20}}, color={255,0,255}),
        Line(points={{-90,-40},{-70,40},{-50,-40},{-30,40},{-10,-40}},
            color={28,108,200})}), Documentation(info="<html>
<p>
This is a simple bipolar double intersective pulse width modulation, 
which derives the boolean fire signal at the output from the duty cycle at the input.
</p>
</html>"));
end SwitchingPWM;
