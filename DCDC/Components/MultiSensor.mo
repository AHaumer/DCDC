within DCDC.Components;
model MultiSensor "Sensor to measure current and voltage"
  extends Modelica.Icons.RoundSensor;
  parameter SI.Frequency f "Base frequency";
  Modelica.Electrical.Analog.Interfaces.PositivePin pc
      "Positive pin, current path"
    annotation (Placement(transformation(extent={{-90,-10},{-110,10}})));
  Modelica.Electrical.Analog.Interfaces.NegativePin nc
      "Negative pin, current path"
    annotation (Placement(transformation(extent={{110,-10},{90,10}})));
  Modelica.Electrical.Analog.Interfaces.NegativePin nv
      "Negative pin, voltage path"
    annotation (Placement(transformation(extent={{10,-110},{-10,-90}})));
  Modelica.Blocks.Interfaces.RealOutput iMean(final quantity="ElectricCurrent",
      final unit="A") "Current as output signal" annotation (Placement(
        transformation(
        origin={-60,110},
        extent={{10,10},{-10,-10}},
        rotation=270)));
  Modelica.Blocks.Interfaces.RealOutput i(final quantity="ElectricCurrent",
      final unit="A") "Current as output signal" annotation (Placement(
        transformation(
        origin={-60,-110},
        extent={{10,10},{-10,-10}},
        rotation=90), iconTransformation(
        extent={{10,10},{-10,-10}},
        rotation=90,
        origin={-60,-110})));
  Modelica.Blocks.Interfaces.RealOutput vMean(final quantity="ElectricPotential",
      final unit="V") "Voltage as output signal" annotation (Placement(
        transformation(
        origin={60,110},
        extent={{10,10},{-10,-10}},
        rotation=270), iconTransformation(
        extent={{10,10},{-10,-10}},
        rotation=270,
        origin={60,110})));
  Modelica.Blocks.Interfaces.RealOutput v(final quantity="ElectricPotential",
      final unit="V") "Voltage as output signal" annotation (Placement(
        transformation(
        origin={60,-110},
        extent={{10,10},{-10,-10}},
        rotation=90), iconTransformation(
        extent={{10,10},{-10,-10}},
        rotation=90,
        origin={60,-110})));
  Modelica.Electrical.Analog.Sensors.CurrentSensor currentSensor
    annotation (Placement(transformation(extent={{-70,-10},{-50,10}})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor voltageSensor annotation (
      Placement(transformation(
        extent={{10,-10},{-10,10}},
        origin={0,-40},
        rotation=90)));
  Modelica.Blocks.Math.Mean meanI(f=f) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={-60,60},
        rotation=90)));
  Modelica.Blocks.Math.Mean meanV(f=f) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={60,60},
        rotation=90)));
equation
  connect(pc, currentSensor.p)
    annotation (Line(points={{-100,0},{-70,0}}, color={0,0,255}));
  connect(currentSensor.n, nc)
    annotation (Line(points={{-50,0},{100,0}}, color={0,0,255}));
  connect(voltageSensor.p, nc)
    annotation (Line(points={{0,-30},{0,0},{100,0}}, color={0,0,255}));
  connect(voltageSensor.n, nv)
    annotation (Line(points={{0,-50},{0,-100}}, color={0,0,255}));
  connect(voltageSensor.v, v)
    annotation (Line(points={{11,-40},{60,-40},{60,-110}}, color={0,0,127}));
  connect(voltageSensor.v, meanV.u)
    annotation (Line(points={{11,-40},{60,-40},{60,48}}, color={0,0,127}));
  connect(meanV.y, vMean)
    annotation (Line(points={{60,71},{60,110}}, color={0,0,127}));
  connect(currentSensor.i, i)
    annotation (Line(points={{-60,-11},{-60,-110}}, color={0,0,127}));
  connect(currentSensor.i, meanI.u) annotation (Line(points={{-60,-11},{-60,-20},
          {-40,-20},{-40,20},{-60,20},{-60,48}}, color={0,0,127}));
  connect(meanI.y, iMean)
    annotation (Line(points={{-60,71},{-60,110}}, color={0,0,127}));
  connect(i, i)
    annotation (Line(points={{-60,-110},{-60,-110}}, color={0,0,127}));
  annotation (
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,100}}), graphics={
      Line(points = {{0,-70},{0,-100}}, color = {0,0,255}),
      Line(points = {{-100,0},{100,0}}, color = {0,0,255}),
      Line(points = {{0,70},{0,40}}),
        Line(points={{-60,-100},{-60,-80},{-42,-56}},
                                                   color={0,0,127}),
        Line(points={{60,-100},{60,-80},{42,-56}},
                                                color={0,0,127}),
        Text(
          extent={{-80,-60},{-40,-100}},
            textColor={64,64,64},
            textString="A"),
        Text(
          extent={{40,-60},{80,-100}},
            textColor={64,64,64},
            textString="V"),
      Text(textColor = {0,0,255}, extent = {{-150,120},{150,160}}, textString = "%name"),
        Text(
          extent={{-80,100},{-40,60}},
            textColor={64,64,64},
            textString="A"),
        Text(
          extent={{40,100},{80,60}},
            textColor={64,64,64},
            textString="V"),
        Line(points={{-60,100},{-60,80},{-42,56}}, color={0,0,127}),
        Line(points={{9,22},{9,2},{-9,-22}},    color={0,0,127},
          origin={51,78},
          rotation=360),
      Line(points={{-100,0},{-30,0}},   color = {0,0,255},
          origin={0,30},
          rotation=90,
          pattern=LinePattern.Dash)}),
    Documentation(info="<html>
<p>
This multi sensor measures current and voltage of a single-phase system.
Additionally, it calculates the mean values of current and voltage over the period given by the base frequency f.
</p>
</html>", revisions="<html>
<ul>
<li><em>20170306</em> first implementation by Anton Haumer</li>
</ul>
</html>"));
end MultiSensor;
