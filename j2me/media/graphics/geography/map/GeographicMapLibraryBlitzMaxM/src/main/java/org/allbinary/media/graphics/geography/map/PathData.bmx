' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses

Type PathData Extends JObject
    Field OFFSET:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathData()
        Self.OFFSET = 400
    End Method

    Method jinit_PathData:PathData()
        Self.jfields_PathData()
        Return Self
    End Method
End Type

Type PathData_S
    Global jinst:PathData_S
    Field instance:PathData

    Function jc:PathData_S()
        If jinst = Null Then
            jinst = New PathData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PathData.jinit_PathData()
    End Method
    

    Function getInstance:PathData()
        Return PathData_S.jc().instance
    End Function
End Type

