' Generated Code Do Not Modify
' package org.allbinary.data.tables.generator
' juses BasicDataTableInterface JLong Exception BasicArrayList HashMap

Interface IdGeneratorEntityInterface Extends BasicDataTableInterface
    Method get:JLong(name:String)
    Method deleteWhere(key:String, value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type IdGeneratorEntityInterface_S
    Global jinst:IdGeneratorEntityInterface_S

    Function jc:IdGeneratorEntityInterface_S()
        If jinst = Null Then
            jinst = New IdGeneratorEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

