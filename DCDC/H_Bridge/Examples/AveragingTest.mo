within DCDC.H_Bridge.Examples;
model AveragingTest
  extends PartialTest(filter(filterData=filterData));
  extends Modelica.Icons.Example;
  Components.AveragingConverter               averagingConverter(
      data=data)
    annotation (Placement(transformation(extent={{-30,-10},{-10,10}})));
  Modelica.Blocks.Sources.Constant vRef(k=data.VLoad)
    annotation (Placement(transformation(extent={{-60,-60},{-40,-40}})));
equation
  connect(vRef.y, averagingConverter.vRef)
    annotation (Line(points={{-39,-50},{-20,-50},{-20,-12}}, color={0,0,127}));
  connect(averagingConverter.dc_n2, resistor.n) annotation (Line(points={{-10,-6},
          {0,-6},{0,-20},{50,-20},{50,-10}},     color={0,0,255}));
  connect(averagingConverter.dc_n1, filter.dc_n2)
    annotation (Line(points={{-30,-6},{-40,-6}}, color={0,0,255}));
  connect(averagingConverter.dc_p1, filter.dc_p2)
    annotation (Line(points={{-30,6},{-40,6}}, color={0,0,255}));
  connect(averagingConverter.dc_p2, inductor.p)
    annotation (Line(points={{-10,6},{0,6},{0,20}}, color={0,0,255}));
  annotation (experiment(
      StopTime=0.0025,
      Interval=1e-06,
      Tolerance=1e-06), Documentation(info="<html>
<p>
This is a model of an averaging 4-quadrant converter, based on averaged values of currents and voltages suppressing switching effects (like current ripple).
</p>
</html>"));
end AveragingTest;
