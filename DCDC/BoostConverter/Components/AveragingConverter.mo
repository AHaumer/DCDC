within DCDC.BoostConverter.Components;
model AveragingConverter "Averaging Boost converter"
  extends DCDC.PartialComponents.PartialAveragingConverter(iDC1(start=0),
    pwm(topology=DCDC.Types.Topology.Boost),
    v2DutyCycle(topology=DCDC.Types.Topology.Boost));
  Modelica.Electrical.Analog.Ideal.IdealDiode diode annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={50,50})));
  Modelica.Electrical.Analog.Basic.Inductor inductor(i(fixed=false), L=data.L)
    annotation (Placement(transformation(extent={{-60,-70},{-80,-50}})));
equation
  connect(dc_n1, dc_n1)
    annotation (Line(points={{-100,-60},{-100,-60}}, color={0,0,255}));
  connect(inductor.n, dc_n1)
    annotation (Line(points={{-80,-60},{-100,-60}}, color={0,0,255}));
  connect(inductor.p, signalCurrent.n) annotation (Line(points={{-60,-60},
          {-50,-60},{-50,10}}, color={0,0,255}));
  connect(multiSensor2.pc, diode.n)
    annotation (Line(points={{60,60},{50,60}}, color={0,0,255}));
  connect(signalVoltage.p, diode.p)
    annotation (Line(points={{50,-10},{50,40}}, color={0,0,255}));
  connect(ground.p, dc_n2)
    annotation (Line(points={{50,-60},{100,-60}}, color={0,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Polygon(points={{-60,80},{60,0},{-60,-80},{-60,80}}, lineColor={28,108,
              200}), Line(points={{60,80},{60,-80}}, color={28,108,200}),
        Text(
          extent={{-100,20},{80,-10}},
          textColor={0,0,0},
          textString="Boost")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
Adds the choke (and the diode inhibiting back-current) to the partial model and sets the correct topology in voltage-to-duty cycle and pwm.
</p>
</html>"));
end AveragingConverter;
