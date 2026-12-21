export DESIGN_NAME = neuromorphic_core
export DESIGN_NICKNAME = aen_pm
export PLATFORM = sky130hd

export VERILOG_FILES = $(DESIGN_HOME)/src/$(DESIGN_NICKNAME)/design.v \
                       $(DESIGN_HOME)/src/$(DESIGN_NICKNAME)/neuromorphic_core.v

export SDC_FILE = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

export CORE_UTILIZATION = 30
export TNS_END_PERCENT = 100
