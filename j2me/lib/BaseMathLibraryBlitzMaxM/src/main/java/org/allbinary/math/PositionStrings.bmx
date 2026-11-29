' Generated Code Do Not Modify
' package org.allbinary.math
' juses

Type PositionStrings Extends JObject
    Field X:String
    Field Y:String
    Field X_LABEL:String
    Field Y_LABEL:String
    Field Z_LABEL:String
    Field DX_LABEL:String
    Field DY_LABEL:String
    Field DZ_LABEL:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PositionStrings()
        Self.X = "x"
        Self.Y = "y"
        Self.X_LABEL = "x: "
        Self.Y_LABEL = "y: "
        Self.Z_LABEL = "z: "
        Self.DX_LABEL = "dx: "
        Self.DY_LABEL = "dy: "
        Self.DZ_LABEL = "dz: "
    End Method

    Method jinit_PositionStrings:PositionStrings()
        Self.jfields_PositionStrings()
        Return Self
    End Method
End Type

Type PositionStrings_S
    Global jinst:PositionStrings_S
    Field instance:PositionStrings

    Function jc:PositionStrings_S()
        If jinst = Null Then
            jinst = New PositionStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PositionStrings.jinit_PositionStrings()
    End Method
    

    Function getInstance:PositionStrings()
        Return PositionStrings_S.jc().instance
    End Function
End Type

