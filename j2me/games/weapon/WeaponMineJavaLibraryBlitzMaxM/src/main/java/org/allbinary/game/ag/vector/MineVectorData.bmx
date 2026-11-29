' Generated Code Do Not Modify
' package org.allbinary.game.ag.vector
' juses

Type MineVectorData Extends JObject
    

    Method jinit_MineVectorData:MineVectorData()
        Return Self
    End Method
End Type

Type MineVectorData_S
    Global jinst:MineVectorData_S
    Field points:Int[][][]

    Function jc:MineVectorData_S()
        If jinst = Null Then
            jinst = New MineVectorData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.points = [[[Int(10), Int(5)], [Int(2), Int(6)], [Int(1000), Int(1000)], [Int(2), Int(2)], [Int(10), Int(9)], [Int(1000), Int(1000)], [Int(10), Int(2)], [Int(2), Int(9)], [Int(1000), Int(1000)], [Int(2), Int(5)], [Int(10), Int(6)], [Int(1000), Int(1000)], [Int(7), Int(9)], [Int(5), Int(2)], [Int(1000), Int(1000)], [Int(7), Int(2)], [Int(5), Int(9)], [Int(1000), Int(1000)]]]
    End Method
End Type

