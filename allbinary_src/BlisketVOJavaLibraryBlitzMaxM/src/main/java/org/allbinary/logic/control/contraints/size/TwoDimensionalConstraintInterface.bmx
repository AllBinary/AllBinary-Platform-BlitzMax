' Generated Code Do Not Modify
' package org.allbinary.logic.control.contraints.size
' juses SizeConstraintInterface

Interface TwoDimensionalConstraintInterface
    Method getHeight:SizeConstraintInterface()
    Method getWidth:SizeConstraintInterface()
    Method setHeight(heightSizeConstraintInterface:SizeConstraintInterface)
    Method setWidth(widthSizeConstraintInterface:SizeConstraintInterface)
End Interface

Type TwoDimensionalConstraintInterface_S
    Global jinst:TwoDimensionalConstraintInterface_S

    Function jc:TwoDimensionalConstraintInterface_S()
        If jinst = Null Then
            jinst = New TwoDimensionalConstraintInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

