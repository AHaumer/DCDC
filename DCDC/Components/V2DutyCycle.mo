within DCDC.Components;
block V2DutyCycle
  extends Modelica.Blocks.Interfaces.SISO;
  parameter SI.Voltage VSource "Source voltage";
  parameter DCDC.Types.Topology topology "Topology of converter";
equation
  if topology == DCDC.Types.Topology.Boost then
    y = max( 0, min( 1, 1 - VSource/u));
  elseif topology == DCDC.Types.Topology.Buck then
    y = max( 0, min( 1, u/VSource));
  else// topology == DCDC.Types.Topology.HBridge
    y = max(-1, min( 1, u/VSource));
  end if;
  annotation (Documentation(info="<html>
<p>
Converts the reference voltage at the input to the duty cycle at the output, dependent on the converter topology.
</p>
</html>"));
end V2DutyCycle;
