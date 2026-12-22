' Generated Code Do Not Modify
' package org.allbinary.layer
' juses AllBinaryLayerFactoryInterface Rectangle AllBinaryLayer StringUtil ViewPosition

Type AllBinaryLayerFactory Extends JObject Implements AllBinaryLayerFactoryInterface
    Field rectangle_AllBinaryLayerFactory_t:Rectangle
    

    Method jinit_AllBinaryLayerFactory:AllBinaryLayerFactory(rectangle_l:Rectangle)
        Self.rectangle_AllBinaryLayerFactory_t = rectangle_l
        Return Self
    End Method
    

    Method getInstance:AllBinaryLayer()
        Local jhaN68604:String = StringUtil_S.getInstance().EMPTY_STRING; Return New AllBinaryLayer.jinit_AllBinaryLayer(jhaN68604, Self.rectangle_AllBinaryLayerFactory_t, ViewPosition_S.getInstanceD())
    End Method
End Type

Type AllBinaryLayerFactory_S
    Global jinst:AllBinaryLayerFactory_S

    Function jc:AllBinaryLayerFactory_S()
        If jinst = Null Then
            jinst = New AllBinaryLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

