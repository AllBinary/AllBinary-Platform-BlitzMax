' Generated Code Do Not Modify
' package org.allbinary.ag.game.vector
' juses

Type HealthVectorData Extends JObject

    Method jinit_HealthVectorData:HealthVectorData()
        Return Self
    End Method
End Type

Type HealthVectorData_S
    Global jinst:HealthVectorData_S
    Field points:Int[][][]

    Function jc:HealthVectorData_S()
        If jinst = Null Then
            jinst = New HealthVectorData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.points = [[[Int(2), Int(1)], [Int(3), Int(2)], [Int(3), Int(2)], [Int(4), Int(1)], [Int(4), Int(1)], [Int(5), Int(1)], [Int(5), Int(1)], [Int(6), Int(2)], [Int(6), Int(2)], [Int(6), Int(3)], [Int(6), Int(3)], [Int(3), Int(6)], [Int(3), Int(6)], [Int(0), Int(3)], [Int(0), Int(3)], [Int(0), Int(2)], [Int(0), Int(2)], [Int(1), Int(1)], [Int(1), Int(1)], [Int(2), Int(1)], [Int(1000), Int(1000)]]]
    End Method
End Type

