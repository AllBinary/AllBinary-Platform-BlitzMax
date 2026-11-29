' Generated Code Do Not Modify
' package org.allbinary.logic.control.contraints.size
' juses TwoDimensionalConstraintInterface SizeConstraintInterface Node

Type TwoDimensionalConstraint Extends JObject Implements TwoDimensionalConstraintInterface
    Field widthSizeConstraintInterface_TwoDimensionalConstraint:SizeConstraintInterface
    Field heightSizeConstraintInterface_TwoDimensionalConstraint:SizeConstraintInterface
    

    Method jinit_TwoDimensionalConstraint:TwoDimensionalConstraint(node_l:Node)
        Return Self
    End Method
    

    Method getHeight:SizeConstraintInterface()
        Return Self.heightSizeConstraintInterface_TwoDimensionalConstraint
    End Method
    

    Method getWidth:SizeConstraintInterface()
        Return Self.widthSizeConstraintInterface_TwoDimensionalConstraint
    End Method
    

    Method setHeight(heightSizeConstraintInterface:SizeConstraintInterface)
        Self.heightSizeConstraintInterface_TwoDimensionalConstraint = heightSizeConstraintInterface
    End Method
    

    Method setWidth(widthSizeConstraintInterface:SizeConstraintInterface)
        Self.widthSizeConstraintInterface_TwoDimensionalConstraint = widthSizeConstraintInterface
    End Method
End Type

Type TwoDimensionalConstraint_S
    Global jinst:TwoDimensionalConstraint_S

    Function jc:TwoDimensionalConstraint_S()
        If jinst = Null Then
            jinst = New TwoDimensionalConstraint_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

