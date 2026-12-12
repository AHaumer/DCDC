within DCDC.Components;
model Filter
  extends Modelica.Blocks.Icons.Block;
  extends Modelica.Electrical.PowerConverters.Interfaces.DCDC.DCtwoPin1(iDC1(start=0));
  extends Modelica.Electrical.PowerConverters.Interfaces.DCDC.DCtwoPin2(vDC2(start=0));
  parameter DataRecords.FilterData filterData
    annotation (Placement(transformation(extent={{-80,70},{-60,90}})));
  SI.Voltage vCD(start=0)=capacitorD.v "Camping capacitor voltage";
  Modelica.Electrical.Analog.Basic.Inductor inductorF(L=filterData.LF)
                                                                 annotation (Placement(transformation(extent={{-42,50},{-22,70}})));
  Modelica.Electrical.Analog.Basic.Capacitor capacitorD(C=filterData.CD)
                                                                   annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={0,30},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.Resistor resistorD(R=filterData.RD)
                                                                 annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={0,-10},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.Capacitor capacitorF(C=filterData.CF)
                                                                   annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={40,30},
        rotation=270)));
equation
  connect(dc_n1, dc_n2)
    annotation (Line(points={{-100,-60},{100,-60}}, color={0,0,255}));
  connect(dc_p1, inductorF.p)
    annotation (Line(points={{-100,60},{-42,60}}, color={0,0,255}));
  connect(capacitorD.n, resistorD.p)
    annotation (Line(points={{0,20},{0,0}}, color={0,0,255}));
  connect(resistorD.n, dc_n2)
    annotation (Line(points={{0,-20},{0,-60},{100,-60}}, color={0,0,255}));
  connect(inductorF.n, dc_p2)
    annotation (Line(points={{-22,60},{100,60}}, color={0,0,255}));
  connect(capacitorD.p, dc_p2)
    annotation (Line(points={{0,40},{0,60},{100,60}}, color={0,0,255}));
  connect(capacitorF.p, dc_p2)
    annotation (Line(points={{40,40},{40,60},{100,60}}, color={0,0,255}));
  connect(capacitorF.n, dc_n2)
    annotation (Line(points={{40,20},{40,-60},{100,-60}}, color={0,0,255}));
  annotation (Icon(graphics={
        Ellipse(extent={{-80,70},{-60,50}}, lineColor={28,108,200}),
        Ellipse(extent={{-60,70},{-40,50}}, lineColor={28,108,200}),
        Ellipse(extent={{-40,70},{-20,50}}, lineColor={28,108,200}),
        Ellipse(extent={{-20,70},{0,50}}, lineColor={28,108,200}),
        Rectangle(
          extent={{-80,60},{0,50}},
          lineColor={255,255,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(points={{-90,60},{-80,60}}, color={28,108,200}),
        Line(points={{0,60},{90,60}}, color={28,108,200}),
        Line(points={{70,60},{70,4}}, color={28,108,200}),
        Line(points={{-90,-60},{90,-60}}, color={28,108,200}),
        Line(points={{70,-4},{70,-60}}, color={28,108,200}),
        Line(points={{60,4},{80,4}}, color={28,108,200}),
        Line(points={{60,-4},{80,-4}}, color={28,108,200}),
        Line(points={{20,24},{40,24}}, color={28,108,200}),
        Line(points={{20,16},{40,16}}, color={28,108,200}),
        Line(points={{30,60},{30,24}}, color={28,108,200}),
        Rectangle(extent={{24,-6},{36,-34}}, lineColor={28,108,200}),
        Line(points={{30,-34},{30,-60}}, color={28,108,200}),
        Line(points={{30,16},{30,-6}}, color={28,108,200})}), Documentation(
        info="<html>
<p>
This ia a LC-lowpass-filter with addtional damping branch to smooth the current drawn from the source of a buck or 4-quadrant converter.
</p>
</html>"));
end Filter;
