' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses RTSLayerUtil ABHashtable WorkWaypoint SmallIntegerSingletonFactory BaseRaceTrackGeographicMap

Type AdvancedRTSLayerUtil Extends JObject

    Method jinit_AdvancedRTSLayerUtil:AdvancedRTSLayerUtil()
        Return Self
    End Method
    

    Method createFakeRTSLayerHashtable:ABHashtable(baseRaceTrackGeographicMap_l:BaseRaceTrackGeographicMap)
        Local hashtable:ABHashtable = RTSLayerUtil_S.getInstance().createFakeRTSLayerHashtable(baseRaceTrackGeographicMap_l)
        hashtable.put(WorkWaypoint_S.jc().ID, SmallIntegerSingletonFactory_S.getInstance().getAt(50))
        Return hashtable
    End Method
End Type

Type AdvancedRTSLayerUtil_S
    Global jinst:AdvancedRTSLayerUtil_S
    Field instance:AdvancedRTSLayerUtil

    Function jc:AdvancedRTSLayerUtil_S()
        If jinst = Null Then
            jinst = New AdvancedRTSLayerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AdvancedRTSLayerUtil.jinit_AdvancedRTSLayerUtil()
    End Method
    

    Function getInstance:AdvancedRTSLayerUtil()
        Return AdvancedRTSLayerUtil_S.jc().instance
    End Function
End Type

