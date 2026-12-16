' Generated Code Do Not Modify
' package org.allbinary.layer
' juses LogUtil BasicArrayListD BasicArrayList AllBinaryLayer Exception CommonStrings AllBinaryLayerManager

Type BasicLayerProcessor Extends JObject
    Field logUtil_t:LogUtil
    Field list_BasicLayerProcessor_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicLayerProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.list_BasicLayerProcessor_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_BasicLayerProcessor:BasicLayerProcessor()
        Self.jfields_BasicLayerProcessor()
        Return Self
    End Method
    

    Method add(layerInterface:AllBinaryLayer)
        If (Not Self.list_BasicLayerProcessor_t.contains(layerInterface)) Then
            Self.list_BasicLayerProcessor_t.add(layerInterface)
        End If
    End Method
    

    Method process(allBinaryLayerManager_l:AllBinaryLayerManager)
        Throw New Exception.jinit_Exception(CommonStrings_S.getInstance().NOT_IMPLEMENTED)
    End Method
    

    Method getList:BasicArrayList()
        Return Self.list_BasicLayerProcessor_t
    End Method
End Type

Type BasicLayerProcessor_S
    Global jinst:BasicLayerProcessor_S
    Field NULL_LAYER_PROCESSOR:BasicLayerProcessor

    Function jc:BasicLayerProcessor_S()
        If jinst = Null Then
            jinst = New BasicLayerProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_LAYER_PROCESSOR = New BasicLayerProcessor.jinit_BasicLayerProcessor()
    End Method
End Type

