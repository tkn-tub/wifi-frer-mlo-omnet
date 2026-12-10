//
// Author: Doganalp Ergenc, 2026
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Lesser General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Lesser General Public License for more details.
//
// You should have received a copy of the GNU Lesser General Public License
// along with this program.  If not, see http://www.gnu.org/licenses/.
//

package mlo_frer.simulations;

import inet.networklayer.configurator.ipv4.Ipv4NetworkConfigurator;
import inet.linklayer.configurator.StreamRedundancyConfigurator;
import inet.physicallayer.wireless.ieee80211.packetlevel.Ieee80211ScalarRadioMedium;
import inet.visualizer.canvas.integrated.IntegratedMultiCanvasVisualizer;
import inet.common.lifecycle.NodeStatus;
import inet.common.scenario.ScenarioManager;
import inet.node.ethernet.EthernetLink;

import mlo_frer.node.Ieee8021CbStation;
import mlo_frer.node.Ieee8021CbAccessPoint;

network BaseNetwork
{
    parameters:
        @figure[panel](type=panel; pos=600,0);
        @display("bgb=600,600");

    submodules:
        visualizer: IntegratedMultiCanvasVisualizer {
            parameters:
                @display("p=50,33");
        }
        radioMedium: Ieee80211ScalarRadioMedium {
            parameters:
                @display("p=50,100");
        }
        // separate medium for the 5 GHz link: links on different bands do not interact,
        // and the medium's same-start-time check must not fire across bands
        radioMedium5GHz: Ieee80211ScalarRadioMedium {
            parameters:
                @display("p=50,233");
        }
        configurator: Ipv4NetworkConfigurator {
            parameters:
                @display("p=50,167");
        }
        scenarioManager: ScenarioManager {
            parameters:
                @display("p=50,300");
        }
        sta1: Ieee8021CbStation {
            parameters:
                @display("p=300,350");
        }
        sta2: Ieee8021CbStation {
            parameters:
                @display("p=300,150");
        }
        ap: Ieee8021CbAccessPoint {
            parameters:
                @display("p=300,250");
        }

}