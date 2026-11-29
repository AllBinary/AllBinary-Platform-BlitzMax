' Generated Code Do Not Modify
' package org.allbinary.game.terrain
' juses AngleFactory Angle

Type BasicTerrainInfo Extends JObject
    Field angle_BasicTerrainInfo_t:Angle
    

    Method jinit_BasicTerrainInfo:BasicTerrainInfo(angle_l:Angle)
        Self.angle_BasicTerrainInfo_t = angle_l
        Return Self
    End Method
    

    Method getAngle:Angle()
        Return Self.angle_BasicTerrainInfo_t
    End Method
    

    Method setAngle(angle_l:Angle)
        Self.angle_BasicTerrainInfo_t = angle_l
    End Method
End Type

Type BasicTerrainInfo_S
    Global jinst:BasicTerrainInfo_S
    Field NULL_BASIC_TERRAIN_INFO:BasicTerrainInfo

    Function jc:BasicTerrainInfo_S()
        If jinst = Null Then
            jinst = New BasicTerrainInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_BASIC_TERRAIN_INFO = New BasicTerrainInfo.jinit_BasicTerrainInfo(AngleFactory_S.getInstance().NOT_ANGLE)
    End Method
End Type

