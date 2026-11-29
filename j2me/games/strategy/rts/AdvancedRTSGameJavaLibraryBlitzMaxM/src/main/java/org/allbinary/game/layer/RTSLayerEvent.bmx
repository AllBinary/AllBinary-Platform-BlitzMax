' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses AllBinaryEventObject NullPathFindingLayer PathFindingLayerInterface StringMaker

Type RTSLayerEvent Extends AllBinaryEventObject
    Field rtsLayer_RTSLayerEvent:PathFindingLayerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSLayerEvent()
        Self.rtsLayer_RTSLayerEvent = NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER
    End Method
    

    Method jinit_RTSLayerEvent:RTSLayerEvent(rtsLayer:PathFindingLayerInterface)
        Self.jinit_AllBinaryEventObject(rtsLayer)
        Self.jfields_RTSLayerEvent()
        Return Self
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("RTSLayerEvent: ~n")
        stringBuffer.append("RTSLayer: ")
        stringBuffer.append(Self.getRtsLayer().toString())
        Return stringBuffer.toString()
    End Method
    

    Method getRtsLayer:PathFindingLayerInterface()
        Return Self.rtsLayer_RTSLayerEvent
    End Method
    

    Method setRtsLayer(rtsLayer:PathFindingLayerInterface)
        Self.rtsLayer_RTSLayerEvent = rtsLayer
    End Method
End Type

Type RTSLayerEvent_S
    Global jinst:RTSLayerEvent_S

    Function jc:RTSLayerEvent_S()
        If jinst = Null Then
            jinst = New RTSLayerEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

