within DCDC.PartialComponents;
partial model PartialSwitchingConverter "Base switching converter"
  extends Modelica.Blocks.Icons.DiscreteBlock;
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
equation
  connect(v2DutyCycle.u, vRef)
    annotation (Line(points={{0,-92},{0,-120}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Polygon(points={{-60,80},{60,0},{-60,-80},{-60,80}}, lineColor={28,108,
              200}), Line(points={{60,80},{60,-80}}, color={28,108,200})}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
Partial model of a switching converter, containing all common components of the different topologies.
</p>
</html>"));
end PartialSwitchingConverter;
