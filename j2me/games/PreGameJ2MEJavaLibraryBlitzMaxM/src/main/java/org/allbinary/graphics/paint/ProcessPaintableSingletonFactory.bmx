' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses ProcessPaintable

Type ProcessPaintableSingletonFactory Extends JObject
    

    Method jinit_ProcessPaintableSingletonFactory:ProcessPaintableSingletonFactory()
        Return Self
    End Method
End Type

Type ProcessPaintableSingletonFactory_S
    Global jinst:ProcessPaintableSingletonFactory_S
    Field SINGLETON:ProcessPaintable

    Function jc:ProcessPaintableSingletonFactory_S()
        If jinst = Null Then
            jinst = New ProcessPaintableSingletonFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New ProcessPaintable.jinit_ProcessPaintable()
    End Method
    

    Function getInstance:ProcessPaintable()
        Return ProcessPaintableSingletonFactory_S.jc().SINGLETON
    End Function
End Type

