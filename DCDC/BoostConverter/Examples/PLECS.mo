within DCDC.BoostConverter.Examples;
model PLECS "Comparison with a PLECS model"
  extends PartialTest;
  extends Modelica.Icons.Example;
  SI.Current iMosFet=mosfet.i "MOSFET current";
  Modelica.Electrical.Analog.Basic.Inductor inductor(i(fixed=true), L=data.L)
    annotation (Placement(transformation(extent={{-40,10},
            {-20,30}})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diode annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={-10,40},
        rotation=90)));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor mosfet annotation (
      Placement(transformation(extent={{10,-10},{-10,10}}, rotation=90,
        origin={-10,0})));
  Modelica.Blocks.Sources.BooleanPulse booleanPulse(
    width=100*data.d,
    period=1/data.fSw,
    startTime=-0.5*data.d/data.fSw)
    annotation (Placement(transformation(extent={{-60,-60},
            {-40,-40}})));
equation
  connect(inductor.n, diode.p)
    annotation (Line(points={{-20,20},{-10,20},{-10,30}},
                                                      color={0,0,255}));
  connect(diode.p, mosfet.p)
    annotation (Line(points={{-10,30},{-10,10}},
                                             color={0,0,255}));
  connect(booleanPulse.y, mosfet.fire) annotation (Line(points={{-39,-50},{-30,-50},
          {-30,-10},{-22,-10}}, color={255,0,255}));
  connect(constantVoltage.p, inductor.p)
    annotation (Line(points={{-80,10},{-80,20},{-40,20}}, color={0,0,255}));
  connect(ground.p, mosfet.n)
    annotation (Line(points={{-80,-20},{-10,-20},{-10,-10}}, color={0,0,255}));
  connect(mosfet.n, capacitor.n) annotation (Line(points={{-10,-10},{-10,
          -20},{10,-20},{10,-10}}, color={0,0,255}));
  connect(diode.n, multiSensor.pc)
    annotation (Line(points={{-10,50},{20,50}}, color={0,0,255}));
  annotation (experiment(
      StopTime=0.0025,
      Interval=1e-06,
      Tolerance=1e-06),
    Documentation(info="<html>
<p>
This is a model of a switching boost converter.<br>
Compare with <a href=\"https://www.plexim.com/de/products/plecs/wbs\">PLECS Web-Based Simulation model</a>.
</p>
</html>"));
end PLECS;
