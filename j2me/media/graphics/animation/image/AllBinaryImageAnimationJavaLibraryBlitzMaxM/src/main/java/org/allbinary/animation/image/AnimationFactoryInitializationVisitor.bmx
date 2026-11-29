' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses CommonSeps CommonLabels StringMaker PositionStrings

Type AnimationFactoryInitializationVisitor Extends JObject
    Field width:Int
    Field height:Int
    Field dx:Int
    Field dy:Int
    Field originalDx:Int
    Field originalDy:Int

    Method jinit_AnimationFactoryInitializationVisitor:AnimationFactoryInitializationVisitor()
        Return Self
    End Method
    

    Method visit()
    End Method
    

    Method toString:String()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(PositionStrings_S.getInstance().DX_LABEL).appendfloat(Float(Self.dx))
        stringBuffer.append(PositionStrings_S.getInstance().DY_LABEL).appendfloat(Float(Self.dy))
        stringBuffer.append(commonLabels_l.WIDTH_LABEL)
        stringBuffer.appendint(Self.width)
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(commonLabels_l.HEIGHT_LABEL)
        stringBuffer.appendint(Self.height)
        Return stringBuffer.toString()
    End Method
End Type

Type AnimationFactoryInitializationVisitor_S
    Global jinst:AnimationFactoryInitializationVisitor_S

    Function jc:AnimationFactoryInitializationVisitor_S()
        If jinst = Null Then
            jinst = New AnimationFactoryInitializationVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

