within DCDC.H_Bridge.Examples;
partial model PartialTest "Example template"
  extends Modelica.Electrical.PowerConverters.Icons.ExampleTemplate;
  parameter DCDC.DataRecords.SystemData data
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  parameter DCDC.DataRecords.FilterData filterData
    annotation (Placement(transformation(extent={{-80,40},{-60,60}})));
  SI.Voltage vLoad=resistor.v "Actual load voltage";
  SI.Current iLoad=resistor.i "Actual load current";
  SI.Current iSource=-constantVoltage.i "Actual source current";
  Modelica.Electrical.Analog.Sources.ConstantVoltage constantVoltage(V=data.VSource)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-80,0})));
  Modelica.Electrical.Analog.Basic.Ground ground annotation (Placement(transformation(extent={{-90,-40},{-70,-20}})));
  DCDC.Components.MultiSensor multiSensor(f=data.fSw)
    annotation (Placement(transformation(extent={{20,40},{40,60}})));
  Modelica.Electrical.Analog.Basic.Resistor resistor(R=data.R)
    annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={50,0})));
  Modelica.Electrical.Analog.Basic.Inductor inductor(i(fixed=true), L=
        data.L) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={0,30},
        rotation=90)));
  DCDC.Components.Filter filter(
    iDC1(fixed=true),
    vDC2(fixed=true, start=data.VSource),
    filterData=filterData,
    vCD(fixed=true, start=data.VSource))
    annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));
equation
  connect(constantVoltage.n, ground.p)
    annotation (Line(points={{-80,-10},{-80,-20}},
                                                   color={0,0,255}));
  connect(multiSensor.nv, resistor.n)
    annotation (Line(points={{30,40},{30,-20},{50,-20},{50,-10}},
                                                         color={0,0,255}));
  connect(constantVoltage.p, filter.dc_p1) annotation (Line(points={{-80,10},{-80,
          20},{-70,20},{-70,6},{-60,6}}, color={0,0,255}));
  connect(ground.p, filter.dc_n1) annotation (Line(points={{-80,-20},{-70,-20},{
          -70,-6},{-60,-6}}, color={0,0,255}));
  connect(inductor.n, multiSensor.pc)
    annotation (Line(points={{0,40},{0,50},{20,50}}, color={0,0,255}));
  connect(multiSensor.nc, resistor.p)
    annotation (Line(points={{40,50},{50,50},{50,10}}, color={0,0,255}));
  annotation (experiment(
      StopTime=0.0025,
      Interval=1e-06,
      Tolerance=1e-06), Documentation(info="<html>
<p>
Contains common components for H-bridge converter examples.
</p>
</html>"));
end PartialTest;
