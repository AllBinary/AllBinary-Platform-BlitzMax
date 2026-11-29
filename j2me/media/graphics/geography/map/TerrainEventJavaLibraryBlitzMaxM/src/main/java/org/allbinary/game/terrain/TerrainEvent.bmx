' Generated Code Do Not Modify
' package org.allbinary.game.terrain
' juses AllBinaryEventObject BasicTerrainInfo StringMaker

Type TerrainEvent Extends AllBinaryEventObject
    Field basicTerrainInfo_TerrainEvent_t:BasicTerrainInfo

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TerrainEvent()
        Self.basicTerrainInfo_TerrainEvent_t = BasicTerrainInfo_S.jc().NULL_BASIC_TERRAIN_INFO
    End Method
    

    Method jinit_TerrainEvent:TerrainEvent(basicTerrainInfo_l:Object)
        Self.jinit_AllBinaryEventObject(basicTerrainInfo_l)
        Self.jfields_TerrainEvent()
        Self.setBasicTerrainInfo(Self.basicTerrainInfo_TerrainEvent_t)
        Return Self
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("TerrainEvent: ~n")
        stringBuffer.append("LayerInterface: ")
        stringBuffer.append(Self.basicTerrainInfo_TerrainEvent_t.toString())
        Return stringBuffer.toString()
    End Method
    

    Method getBasicTerrainInfo:BasicTerrainInfo()
        Return Self.basicTerrainInfo_TerrainEvent_t
    End Method
    

    Method setBasicTerrainInfo(basicTerrainInfo_l:BasicTerrainInfo)
        Self.basicTerrainInfo_TerrainEvent_t = basicTerrainInfo_l
    End Method
    

    Method setBasicTerrainInfoForCircularStaticPool(basicTerrainInfo_l:BasicTerrainInfo)
        Self.basicTerrainInfo_TerrainEvent_t = basicTerrainInfo_l
    End Method
End Type

Type TerrainEvent_S
    Global jinst:TerrainEvent_S

    Function jc:TerrainEvent_S()
        If jinst = Null Then
            jinst = New TerrainEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

