' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses BasicArrayListD BasicArrayList StringMaker

Type PlayerOwnedRTSLayers Extends JObject
    Field rtsLayerList:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlayerOwnedRTSLayers()
        Self.rtsLayerList = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_PlayerOwnedRTSLayers:PlayerOwnedRTSLayers()
        Self.jfields_PlayerOwnedRTSLayers()
        Return Self
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("All: ")
        stringBuffer.appendint(Self.rtsLayerList.size())
        Return stringBuffer.toString()
    End Method
End Type

Type PlayerOwnedRTSLayers_S
    Global jinst:PlayerOwnedRTSLayers_S

    Function jc:PlayerOwnedRTSLayers_S()
        If jinst = Null Then
            jinst = New PlayerOwnedRTSLayers_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

