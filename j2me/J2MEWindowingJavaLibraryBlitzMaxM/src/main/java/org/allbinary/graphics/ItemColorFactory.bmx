' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses

Type ItemColorFactory Extends JObject
    Field INVERT_PAINT:Int
    Field PAINT:Int
    Field TEXT_FIELD_NO_FOCUS:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ItemColorFactory()
        Self.INVERT_PAINT = $FF000000
        Self.PAINT = $FFe07718
        Self.TEXT_FIELD_NO_FOCUS = $7F7F7F
    End Method

    Method jinit_ItemColorFactory:ItemColorFactory()
        Self.jfields_ItemColorFactory()
        Return Self
    End Method
End Type

Type ItemColorFactory_S
    Global jinst:ItemColorFactory_S
    Field instance:ItemColorFactory

    Function jc:ItemColorFactory_S()
        If jinst = Null Then
            jinst = New ItemColorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ItemColorFactory.jinit_ItemColorFactory()
    End Method
    

    Function getInstance:ItemColorFactory()
        Return ItemColorFactory_S.jc().instance
    End Function
End Type

