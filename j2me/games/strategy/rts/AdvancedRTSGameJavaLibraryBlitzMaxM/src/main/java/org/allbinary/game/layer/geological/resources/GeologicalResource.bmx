' Generated Code Do Not Modify
' package org.allbinary.game.layer.geological.resources
' juses JInteger

Type GeologicalResource Extends JObject
    Field total_GeologicalResource:Int
    Field initTotal_GeologicalResource:Int
    

    Method jinit_GeologicalResource:GeologicalResource(initTotal:Int)
        Self.initTotal_GeologicalResource = initTotal
        Self.init()
        Return Self
    End Method
    

    Method init()
        Self.setTotal(Self.initTotal_GeologicalResource)
    End Method
    

    Method add(value:Int)
        Local max:Int = JInteger_S.jc().MAX_VALUE
        If (Self.getTotal() + value) > max Then
            Self.setTotal(max)
        Else
            Self.setTotal(Self.getTotal() + value)
        End If
    End Method
    

    Method remove(value:Int)
        If (Self.getTotal() - value) < 0 Then
            Self.setTotal(0)
        Else
            Self.setTotal(Self.getTotal() - value)
        End If
    End Method
    

    Method getTotal:Int()
        Return Self.total_GeologicalResource
    End Method
    

    Method setTotal(total:Int)
        Self.total_GeologicalResource = total
    End Method
End Type

Type GeologicalResource_S
    Global jinst:GeologicalResource_S

    Function jc:GeologicalResource_S()
        If jinst = Null Then
            jinst = New GeologicalResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

