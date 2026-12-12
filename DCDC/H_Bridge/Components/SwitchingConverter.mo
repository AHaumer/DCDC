within DCDC.H_Bridge.Components;
model SwitchingConverter "Switching H-bridge converter"
  extends DCDC.PartialComponents.PartialSwitchingConverter(
    v2DutyCycle(topology=DCDC.Types.Topology.HBridge));
  Modelica.Blocks.Interfaces.RealInput vRef annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={0,-120})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diodeHS_p
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-70,40})));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor mosFetHS_p
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-50,40})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diodeLS_p
    annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-70,-40})));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor mosFetLS_p
    annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-50,-40})));
  Modelica.Blocks.Logical.Not not_p
    annotation (Placement(transformation(extent={{10,10},{-10,-10}},
        origin={-30,-30},
        rotation=90)));
  Modelica.Electrical.Analog.Ideal.IdealDiode diodeHS_n
    annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={70,40})));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor mosFetHS_n
    annotation (
      Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={50,40})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diodeLS_n
    annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={70,-40})));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor mosFetLS_n
    annotation (
      Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={50,-40})));
  Modelica.Blocks.Logical.Not not_n annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        origin={30,-30},
        rotation=90)));
  UnipolarPWM pwm(fSw=data.fSw) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={0,-10},
        rotation=90)));
equation
  connect(diodeHS_p.n, mosFetHS_p.p)
    annotation (Line(points={{-70,50},{-50,50}}, color={0,0,255}));
  connect(diodeHS_p.p, mosFetHS_p.n)
    annotation (Line(points={{-70,30},{-50,30}}, color={0,0,255}));
  connect(dc_p1, diodeHS_p.n)
    annotation (Line(points={{-100,60},{-70,60},{-70,50}}, color={0,0,255}));
  connect(dc_n1, diodeLS_p.p) annotation (Line(points={{-100,-60},{-70,-60},{-70,
          -50}}, color={0,0,255}));
  connect(diodeLS_p.p, mosFetLS_p.n)
    annotation (Line(points={{-70,-50},{-50,-50}}, color={0,0,255}));
  connect(diodeLS_p.n, mosFetLS_p.p)
    annotation (Line(points={{-70,-30},{-50,-30}}, color={0,0,255}));
  connect(diodeLS_p.n, diodeHS_p.p)
    annotation (Line(points={{-70,-30},{-70,30}}, color={0,0,255}));
  connect(mosFetHS_p.fire, not_p.u)
    annotation (Line(points={{-38,30},{-30,30},{-30,-18}}, color={255,0,255}));
  connect(not_p.y, mosFetLS_p.fire) annotation (Line(points={{-30,-41},{-30,-50},
          {-38,-50}}, color={255,0,255}));
  connect(mosFetHS_n.p, diodeHS_n.n)
    annotation (Line(points={{50,50},{70,50}}, color={0,0,255}));
  connect(mosFetHS_n.n, diodeHS_n.p)
    annotation (Line(points={{50,30},{70,30}}, color={0,0,255}));
  connect(mosFetLS_n.p, diodeLS_n.n)
    annotation (Line(points={{50,-30},{70,-30}}, color={0,0,255}));
  connect(mosFetLS_n.n, diodeLS_n.p)
    annotation (Line(points={{50,-50},{70,-50}}, color={0,0,255}));
  connect(not_n.y, mosFetLS_n.fire) annotation (Line(points={{30,-41},{30,
          -50},{38,-50}}, color={255,0,255}));
  connect(not_n.u, mosFetHS_n.fire) annotation (Line(points={{30,-18},{30,
          30},{38,30}}, color={255,0,255}));
  connect(diodeHS_n.p, diodeLS_n.n)
    annotation (Line(points={{70,30},{70,-30}}, color={0,0,255}));
  connect(dc_n1, diodeLS_n.p)
    annotation (Line(points={{-100,-60},{70,-60},{70,-50}}, color={0,0,255}));
  connect(dc_p1, diodeHS_n.n)
    annotation (Line(points={{-100,60},{70,60},{70,50}}, color={0,0,255}));
  connect(dc_p2, diodeHS_p.p) annotation (Line(points={{100,60},{100,20},{-70,20},
          {-70,30}}, color={0,0,255}));
  connect(dc_n2, diodeLS_n.n) annotation (Line(points={{100,-60},{100,-20},{70,-20},
          {70,-30}}, color={0,0,255}));
  connect(v2DutyCycle.y, pwm.u)
    annotation (Line(points={{0,-69},{0,-22}}, color={0,0,127}));
  connect(pwm.fireL, mosFetHS_p.fire) annotation (Line(points={{-6,1},{-6,
          30},{-38,30}}, color={255,0,255}));
  connect(pwm.fireR, mosFetHS_n.fire)
    annotation (Line(points={{6,1},{6,30},{38,30}}, color={255,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Polygon(points={{-60,80},{60,0},{-60,-80},{-60,80}}, lineColor={255,0,
              255}), Line(points={{60,80},{60,-80}}, color={255,0,255}),
        Text(
          extent={{-100,20},{80,-10}},
          textColor={0,0,0},
          textString="H")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
Adds the necessary components to the partial model for the structure of a 4-quadrant converter.
</p>
</html>"));
end SwitchingConverter;
