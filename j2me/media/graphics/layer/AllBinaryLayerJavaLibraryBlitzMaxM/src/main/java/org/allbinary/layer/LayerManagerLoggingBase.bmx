' Generated Code Do Not Modify
' package org.allbinary.layer
' juses AllBinaryLayer Exception ABLayerManager

Type LayerManagerLoggingBase Extends JObject

    Method jinit_LayerManagerLoggingBase:LayerManagerLoggingBase()
        Return Self
    End Method
    

    Method append(layerInterface:AllBinaryLayer)
    End Method
    

    Method appendAt(layerInterface:AllBinaryLayer, index:Int)
    End Method
    

    Method remove(layerInterface:AllBinaryLayer)
    End Method
    

    Method removeResult(layerManager_l:ABLayerManager, layerInterface:AllBinaryLayer, result:Int)
    End Method
    

    Method clear()
    End Method
End Type

Type LayerManagerLoggingBase_S
    Global jinst:LayerManagerLoggingBase_S

    Function jc:LayerManagerLoggingBase_S()
        If jinst = Null Then
            jinst = New LayerManagerLoggingBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

