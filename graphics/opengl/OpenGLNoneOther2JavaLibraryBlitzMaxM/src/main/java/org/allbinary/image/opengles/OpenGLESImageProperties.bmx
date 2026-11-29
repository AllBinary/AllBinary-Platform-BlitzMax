' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses

Type OpenGLESImageProperties Extends JObject
    Field textureID:Int
    Field scaleX:Float
    Field scaleY:Float
    Field scaleX2:Float
    Field scaleY2:Float
    Field angle:Int
    Field redf:Float
    Field greenf:Float
    Field bluef:Float
    Field alphaf:Float

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESImageProperties()
        Self.textureID = -1
        Self.scaleX = 1.0:Float
        Self.scaleY = 1.0:Float
        Self.scaleX2 = 1.0:Float
        Self.scaleY2 = 1.0:Float
        Self.redf = 1.0:Float
        Self.greenf = 1.0:Float
        Self.bluef = 1.0:Float
        Self.alphaf = 1.0:Float
    End Method

    Method jinit_OpenGLESImageProperties:OpenGLESImageProperties()
        Self.jfields_OpenGLESImageProperties()
        Return Self
    End Method
End Type

Type OpenGLESImageProperties_S
    Global jinst:OpenGLESImageProperties_S

    Function jc:OpenGLESImageProperties_S()
        If jinst = Null Then
            jinst = New OpenGLESImageProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

