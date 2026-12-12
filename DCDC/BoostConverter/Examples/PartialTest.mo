within DCDC.BoostConverter.Examples;
partial model PartialTest "Example template"
  extends Modelica.Electrical.PowerConverters.Icons.ExampleTemplate;
  parameter DCDC.DataRecords.SystemData data(
    VSource=12,
    R=5,
    VLoad=24,
    d=1 - data.VSource/data.VLoad,
    ISource=data.ILoad/(1 - data.d))
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  SI.Voltage vLoad=resistor.v "Actual load voltage";
  SI.Current iLoad=resistor.i "Actual load current";
  SI.Current iSource=-constantVoltage.i "Actual source current";
  Modelica.Electrical.Analog.Sources.ConstantVoltage constantVoltage(V=data.VSource)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={-80,0},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.Ground ground annotation (Placement(transformation(extent={{-90,-40},
            {-70,-20}})));
  DCDC.Components.MultiSensor multiSensor(f=data.fSw)
    annotation (Placement(transformation(extent={{20,40},{40,60}})));
  Modelica.Electrical.Analog.Basic.Resistor resistor(R=data.R)
    annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={50,0},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.Capacitor capacitor(v(fixed=true), C=data.C)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={10,0},
        rotation=270)));
equation
  connect(constantVoltage.n, ground.p)
    annotation (Line(points={{-80,-10},{-80,-20}}, color={0,0,255}));
  connect(multiSensor.nc, resistor.p)
    annotation (Line(points={{40,50},{50,50},{50,10}}, color={0,0,255}));
  connect(multiSensor.nv, resistor.n) annotation (Line(points={{30,40},{30,
          -20},{50,-20},{50,-10}}, color={0,0,255}));
  connect(resistor.n, capacitor.n) annotation (Line(points={{50,-10},{50,
          -20},{10,-20},{10,-10}}, color={0,0,255}));
  connect(capacitor.p, multiSensor.pc)
    annotation (Line(points={{10,10},{10,50},{20,50}}, color={0,0,255}));
  annotation (experiment(
      StopTime=0.0025,
      Interval=1e-06,
      Tolerance=1e-06),
    Documentation(info="<html>
<p>
Contains common components for boost converter examples.
</p>
</html>"));
end PartialTest;
