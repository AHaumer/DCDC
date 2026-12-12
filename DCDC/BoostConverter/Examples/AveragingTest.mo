within DCDC.BoostConverter.Examples;
model AveragingTest
  extends Examples.PartialTest;
  extends Modelica.Icons.Example;
  Components.AveragingConverter averagingConverter(iDC1(fixed=true), data=data)
    annotation (Placement(transformation(extent={{-30,-10},{-10,10}})));
  Modelica.Blocks.Sources.Constant vRef(k=data.VLoad)
    annotation (Placement(transformation(extent={{-60,-60},
            {-40,-40}})));
equation
  connect(vRef.y,averagingConverter .vRef)
    annotation (Line(points={{-39,-50},{-20,-50},{-20,-12}}, color={0,0,127}));
  connect(constantVoltage.n,averagingConverter .dc_n1) annotation (Line(points={{-80,-10},
          {-80,-20},{-40,-20},{-40,-6},{-30,-6}}, color={0,0,255}));
  connect(constantVoltage.p, averagingConverter.dc_p1) annotation (Line(
        points={{-80,10},{-80,20},{-40,20},{-40,6},{-30,6}},
                                                    color={0,0,255}));
  connect(averagingConverter.dc_p2, multiSensor.pc) annotation (Line(
        points={{-10,6},{0,6},{0,20},{10,20},{10,50},{20,50}}, color={0,0,
          255}));
  connect(averagingConverter.dc_n2, capacitor.n) annotation (Line(points=
          {{-10,-6},{0,-6},{0,-20},{10,-20},{10,-10}}, color={0,0,255}));
  annotation (experiment(
      StopTime=0.0025,
      Interval=1e-06,
      Tolerance=1e-06),
    Documentation(info="<html>
<p>
This is a model of an averaging boost converter, based on averaged values of currents and voltages suppressing switching effects (like current ripple).
</p>
</html>"));
end AveragingTest;
