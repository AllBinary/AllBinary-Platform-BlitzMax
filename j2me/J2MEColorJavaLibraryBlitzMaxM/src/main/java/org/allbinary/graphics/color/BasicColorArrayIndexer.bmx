' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses BasicColor CircularIndexUtil

Type BasicColorArrayIndexer Extends JObject
    Field basicColorArray_BasicColorArrayIndexer:BasicColor[]
    Field circularIndexUtil_BasicColorArrayIndexer_t:CircularIndexUtil
    

    Method jinit_BasicColorArrayIndexer:BasicColorArrayIndexer(basicColorArray:BasicColor[])
        Self.basicColorArray_BasicColorArrayIndexer = basicColorArray
        Self.circularIndexUtil_BasicColorArrayIndexer_t = CircularIndexUtil_S.createInstance(Self.basicColorArray_BasicColorArrayIndexer.Length)
        Return Self
    End Method
    

    Method next_()
        Self.circularIndexUtil_BasicColorArrayIndexer_t.next_()
    End Method
    

    Method get:BasicColor()
        Return BasicColor(JR.agetO(Self.basicColorArray_BasicColorArrayIndexer, Self.circularIndexUtil_BasicColorArrayIndexer_t.getIndex()))
    End Method
    

    Method getBasicColorArray:BasicColor[]()
        Return Self.basicColorArray_BasicColorArrayIndexer
    End Method
End Type

Type BasicColorArrayIndexer_S
    Global jinst:BasicColorArrayIndexer_S

    Function jc:BasicColorArrayIndexer_S()
        If jinst = Null Then
            jinst = New BasicColorArrayIndexer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

