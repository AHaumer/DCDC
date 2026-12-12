within DCDC.Components;
block AveragingPWM
  extends Modelica.Blocks.Interfaces.SISO(y(start=y_start));
  import Modelica.Blocks.Types.Init;
  parameter SI.Frequency fSw "Switching frequency";
  parameter DCDC.Types.Topology topology "Topology of converter";
  parameter Init initType=Init.InitialOutput
    "Type of initialization (1: no init, 2: steady state, 3/4: initial output)" annotation(Evaluate=true,
      Dialog(group="Initialization"));
  parameter Real y_start=0 "Initial or guess value of output (= state)"
    annotation (Dialog(group="Initialization"));
  Modelica.Blocks.Interfaces.RealInput vSource "Connector of Real input signal"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        origin={0,-120},
      rotation=90)));
protected
  SI.Voltage vRef "Reference voltage";
initial equation
  if initType == Init.SteadyState then
    der(y) = 0;
  elseif initType == Init.InitialState or initType == Init.InitialOutput then
    y = y_start;
  end if;
equation
  if topology == DCDC.Types.Topology.Boost then
    vRef = vSource/(1 - u);
  else
    vRef = vSource*u;
  end if;
  //delay by one switching period
  der(y) = (vRef - y)*fSw;
  annotation (Documentation(info="<html>
<p>
Converts the duty cycle at the input to the average voltage at the output, dependent on the converter tpology and the actual source voltage at the second input.
</p>
</html>"));
end AveragingPWM;
