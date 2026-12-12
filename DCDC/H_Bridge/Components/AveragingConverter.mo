within DCDC.H_Bridge.Components;
model AveragingConverter "Averaging H-bridge converter"
  extends DCDC.PartialComponents.PartialAveragingConverter(
    pwm(topology=DCDC.Types.Topology.HBridge),
    v2DutyCycle(topology=DCDC.Types.Topology.HBridge));
equation
  connect(signalCurrent.n, dc_n1) annotation (Line(points={{-50,10},{-50,
          -60},{-100,-60}}, color={0,0,255}));
  connect(ground.p, dc_n2)
    annotation (Line(points={{50,-60},{100,-60}}, color={0,0,255}));
  connect(signalVoltage.p, multiSensor2.pc)
    annotation (Line(points={{50,-10},{50,60},{60,60}}, color={0,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Polygon(points={{-60,80},{60,0},{-60,-80},{-60,80}}, lineColor={28,108,
              200}), Line(points={{60,80},{60,-80}}, color={28,108,200}),
        Text(
          extent={{-100,20},{80,-10}},
          textColor={0,0,0},
          textString="H")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
Just sets the correct topology in voltage-to-duty cycle and pwm.
</p>
</html>"));
end AveragingConverter;
