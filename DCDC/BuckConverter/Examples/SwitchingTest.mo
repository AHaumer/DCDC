within DCDC.BuckConverter.Examples;
model SwitchingTest
  extends Examples.PartialTest;
  extends Modelica.Icons.Example;
  Components.SwitchingConverter switchingConverter(
    iDC2(fixed=true), data=data)
    annotation (Placement(transformation(extent={{-30,-10},{-10,10}})));
  Modelica.Blocks.Sources.Constant vRef(k=data.VLoad)
    annotation (Placement(transformation(extent={{-60,-60},{-40,-40}})));
equation
  connect(switchingConverter.dc_p2, multiSensor.pc) annotation (Line(points={{-10,6},
          {0,6},{0,50},{20,50}},        color={0,0,255}));
  connect(switchingConverter.dc_n2, resistor.n) annotation (Line(points={{-10,-6},
          {0,-6},{0,-20},{50,-20},{50,-10}},         color={0,0,255}));
  connect(vRef.y, switchingConverter.vRef)
    annotation (Line(points={{-39,-50},{-20,-50},{-20,-12}}, color={0,0,127}));
  connect(filter.dc_n2, switchingConverter.dc_n1)
    annotation (Line(points={{-40,-6},{-30,-6}}, color={0,0,255}));
  connect(filter.dc_p2, switchingConverter.dc_p1)
    annotation (Line(points={{-40,6},{-30,6}}, color={0,0,255}));
  annotation (experiment(
      StopTime=0.0025,
      Interval=1e-06,
      Tolerance=1e-06), Documentation(info="<html>
<p>
This is a model of a switching buck converter.
</p>
</html>"));
end SwitchingTest;
