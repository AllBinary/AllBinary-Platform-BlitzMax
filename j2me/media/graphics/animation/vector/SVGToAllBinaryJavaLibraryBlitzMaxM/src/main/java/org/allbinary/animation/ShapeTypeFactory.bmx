' Generated Code Do Not Modify
' package org.allbinary.animation
' juses ShapeType

Type ShapeTypeFactory Extends JObject
    Field KEY_LINE:String
    Field KEY_CIRCLE:String
    Field KEY_RECTANGLE:String
    Field KEY_RECT:String
    Field LINE:ShapeType
    Field CIRCLE:ShapeType
    Field RECTANGLE:ShapeType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShapeTypeFactory()
        Self.KEY_LINE = "line"
        Self.KEY_CIRCLE = "circle"
        Self.KEY_RECTANGLE = "rectangle"
        Self.KEY_RECT = "rect"
    End Method
    

    Method jinit_ShapeTypeFactory:ShapeTypeFactory()
        Self.jfields_ShapeTypeFactory()
        Self.LINE = New ShapeType.jinit_ShapeType(Self.KEY_LINE)
        Self.CIRCLE = New ShapeType.jinit_ShapeType(Self.KEY_CIRCLE)
        Self.RECTANGLE = New ShapeType.jinit_ShapeType(Self.KEY_RECTANGLE)
        Return Self
    End Method
End Type

Type ShapeTypeFactory_S
    Global jinst:ShapeTypeFactory_S
    Field instance:ShapeTypeFactory

    Function jc:ShapeTypeFactory_S()
        If jinst = Null Then
            jinst = New ShapeTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ShapeTypeFactory.jinit_ShapeTypeFactory()
    End Method
    

    Function getInstance:ShapeTypeFactory()
        Return ShapeTypeFactory_S.jc().instance
    End Function
End Type

