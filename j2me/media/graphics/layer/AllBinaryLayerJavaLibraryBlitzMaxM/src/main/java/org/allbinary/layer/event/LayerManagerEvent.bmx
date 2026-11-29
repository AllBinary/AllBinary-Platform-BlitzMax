' Generated Code Do Not Modify
' package org.allbinary.layer.event
' juses AllBinaryEventObject AllBinaryLayer ABLayerManager StringMaker

Type LayerManagerEvent Extends AllBinaryEventObject
    Field layerInterface_LayerManagerEvent:AllBinaryLayer
    Field crud_LayerManagerEvent:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerManagerEvent()
        Self.layerInterface_LayerManagerEvent = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
    End Method
    

    Method jinit_LayerManagerEvent:LayerManagerEvent(layerManager_l:ABLayerManager, crud:String)
        Self.jinit_AllBinaryEventObject(layerManager_l)
        Self.jfields_LayerManagerEvent()
        Self.crud_LayerManagerEvent = crud
        Return Self
    End Method
    

    Method getLayerInterface:AllBinaryLayer()
        Return Self.layerInterface_LayerManagerEvent
    End Method
    

    Method setLayerInterface(layerInterface:AllBinaryLayer)
        Self.layerInterface_LayerManagerEvent = layerInterface
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("LayerManagerEvent: ~n")
        stringBuffer.append("LayerInterface: ")
        stringBuffer.append(Self.getLayerInterface().toString())
        stringBuffer.append("~nCRUD: ")
        stringBuffer.append(Self.crud_LayerManagerEvent)
        Return stringBuffer.toString()
    End Method
End Type

Type LayerManagerEvent_S
    Global jinst:LayerManagerEvent_S

    Function jc:LayerManagerEvent_S()
        If jinst = Null Then
            jinst = New LayerManagerEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

