within DCDC.PartialComponents;
partial model PartialAveragingConverter "Base averaging converter"
  extends Modelica.Blocks.Icons.Block;
  extends Modelica.Electrical.PowerConverters.Interfaces.DCDC.DCtwoPin1;
  extends Modelica.Electrical.PowerConverters.Interfaces.DCDC.DCtwoPin2;
  parameter DataRecords.SystemData data
    annotation (Placement(transformation(extent={{-10,70},{10,90}})));
  Modelica.Blocks.Interfaces.RealInput vRef annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={0,-120})));
  DCDC.Components.V2DutyCycle v2DutyCycle(VSource=data.VSource) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={0,-80},
        rotation=90)));
  Modelica.Electrical.Analog.Sensors.MultiSensor multiSensor1
    annotation (Placement(transformation(extent={{-80,50},{-60,70}})));
  Modelica.Electrical.Analog.Sensors.MultiSensor multiSensor2
    annotation (Placement(transformation(extent={{60,50},{80,70}})));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{40,-80},{60,-60}})));
  Modelica.Electrical.Analog.Sources.SignalCurrent signalCurrent annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-50,20})));
  Modelica.Electrical.Analog.Sources.SignalVoltage signalVoltage annotation (
      Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={50,-20})));
  Modelica.Blocks.Continuous.Integrator integralController(k=1e6)
    annotation (Placement(transformation(extent={{0,10},{-20,30}})));
  Modelica.Blocks.Math.Feedback feedback
    annotation (Placement(transformation(extent={{30,30},{10,10}})));
  DCDC.Components.AveragingPWM pwm(fSw=data.fSw) annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        origin={0,-40},
        rotation=90)));
equation
  connect(multiSensor1.pc, multiSensor1.pv)
    annotation (Line(points={{-80,60},{-80,70},{-70,70}}, color={0,0,255}));
  connect(multiSensor1.nc, signalCurrent.p)
    annotation (Line(points={{-60,60},{-50,60},{-50,30}}, color={0,0,255}));
  connect(ground.p, signalVoltage.n)
    annotation (Line(points={{50,-60},{50,-30}}, color={0,0,255}));
  connect(multiSensor2.pc, multiSensor2.pv)
    annotation (Line(points={{60,60},{60,70},{70,70}}, color={0,0,255}));
  connect(integralController.y, signalCurrent.i)
    annotation (Line(points={{-21,20},{-38,20}}, color={0,0,127}));
  connect(multiSensor2.power, feedback.u1)
    annotation (Line(points={{59,54},{59,20},{28,20}}, color={0,0,127}));
  connect(multiSensor1.power, feedback.u2) annotation (Line(points={{-81,54},{-81,
          40},{20,40},{20,28}}, color={0,0,127}));
  connect(feedback.y, integralController.u)
    annotation (Line(points={{11,20},{2,20}}, color={0,0,127}));
  connect(dc_p1, multiSensor1.pc)
    annotation (Line(points={{-100,60},{-80,60}}, color={0,0,255}));
  connect(multiSensor2.nc, dc_p2)
    annotation (Line(points={{80,60},{100,60}}, color={0,0,255}));
  connect(v2DutyCycle.y, pwm.u)
    annotation (Line(points={{0,-69},{0,-52}}, color={0,0,127}));
  connect(signalVoltage.n, multiSensor2.nv)
    annotation (Line(points={{50,-30},{70,-30},{70,50}}, color={0,0,255}));
  connect(multiSensor1.nv, signalCurrent.n) annotation (Line(points={{-70,
          50},{-70,10},{-50,10}}, color={0,0,255}));
  connect(v2DutyCycle.u, vRef)
    annotation (Line(points={{0,-92},{0,-120}}, color={0,0,127}));
  connect(multiSensor1.v, pwm.vSource) annotation (Line(points={{-64,49},{
          -64,-40},{-12,-40}}, color={0,0,127}));
  connect(pwm.y, signalVoltage.v)
    annotation (Line(points={{0,-29},{0,-20},{38,-20}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Polygon(points={{-60,80},{60,0},{-60,-80},{-60,80}}, lineColor={28,108,
              200}), Line(points={{60,80},{60,-80}}, color={28,108,200})}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
Partial model of an averaging converter, containing all common components of the different topologies.
</p>
</html>"));
end PartialAveragingConverter;
