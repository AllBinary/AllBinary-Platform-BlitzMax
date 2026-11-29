' Generated Code Do Not Modify
' package org.allbinary.layer
' juses AllBinaryLayerManager Exception

Interface BasicLayerProcessorInterface
    Method process(allBinaryLayerManager_l:AllBinaryLayerManager)
End Interface

Type BasicLayerProcessorInterface_S
    Global jinst:BasicLayerProcessorInterface_S

    Function jc:BasicLayerProcessorInterface_S()
        If jinst = Null Then
            jinst = New BasicLayerProcessorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

