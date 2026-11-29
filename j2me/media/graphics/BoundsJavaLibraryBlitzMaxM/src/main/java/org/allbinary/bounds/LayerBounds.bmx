' Generated Code Do Not Modify
' package org.allbinary.bounds
' juses BoundsChangeEventListener LogUtil Rectangle BoundsVisitorInterface ForcedLogUtil EventStrings AllBinaryEventObject BoundsChangeEvent

Type LayerBounds Extends JObject Implements BoundsChangeEventListener
    Field logUtil_t:LogUtil
    Field rectangle_t:Rectangle

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerBounds()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_LayerBounds:LayerBounds(rectangle_l:Rectangle)
        Self.jfields_LayerBounds()
        Self.rectangle_t = rectangle_l
        Return Self
    End Method
    

    Method getRectangleP:Rectangle()
        Return Self.rectangle_t
    End Method
    

    Method visit(boundsVisitorInterface_l:BoundsVisitorInterface)
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onBoundsChangeEvent(boundsChangeEvent_l:BoundsChangeEvent)
        Self.rectangle_t = boundsChangeEvent_l.getRectangle()
    End Method
End Type

Type LayerBounds_S
    Global jinst:LayerBounds_S

    Function jc:LayerBounds_S()
        If jinst = Null Then
            jinst = New LayerBounds_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

