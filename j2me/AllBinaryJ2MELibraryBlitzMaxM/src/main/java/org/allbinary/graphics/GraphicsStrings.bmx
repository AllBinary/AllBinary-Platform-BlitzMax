' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses

Type GraphicsStrings Extends JObject
    Field ANIMATION:String
    Field ANGLE:String
    Field MOVEMENT_ANGLE:String
    Field ROTATION:String
    Field OPACITY:String
    Field HTML:String
    Field WIDTH:String
    Field HEIGHT:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GraphicsStrings()
        Self.ANIMATION = "animation"
        Self.ANGLE = "angle"
        Self.MOVEMENT_ANGLE = "movement_angle"
        Self.ROTATION = "rotation"
        Self.OPACITY = "opacity"
        Self.HTML = "HTML"
        Self.WIDTH = "width"
        Self.HEIGHT = "height"
    End Method

    Method jinit_GraphicsStrings:GraphicsStrings()
        Self.jfields_GraphicsStrings()
        Return Self
    End Method
End Type

Type GraphicsStrings_S
    Global jinst:GraphicsStrings_S
    Field instance:GraphicsStrings

    Function jc:GraphicsStrings_S()
        If jinst = Null Then
            jinst = New GraphicsStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GraphicsStrings.jinit_GraphicsStrings()
    End Method
    

    Function getInstance:GraphicsStrings()
        Return GraphicsStrings_S.jc().instance
    End Function
End Type

