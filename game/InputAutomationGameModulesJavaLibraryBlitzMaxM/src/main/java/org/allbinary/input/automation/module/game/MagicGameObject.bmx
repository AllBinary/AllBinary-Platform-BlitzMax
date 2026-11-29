' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game
' juses MeteredGameObject MagicGameObjectInterface BufferedImage JInteger Exception StringMaker CommonSeps

Type MagicGameObject Extends MeteredGameObject Implements MagicGameObjectInterface
    Field MP_LABEL_MagicGameObject:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MagicGameObject()
        Self.MP_LABEL_MagicGameObject = "MP:"
    End Method
    

    Method jinit_MagicGameObject:MagicGameObject(bufferedImage_l:BufferedImage[], minX:JInteger, maxX:JInteger, y:JInteger)
        Self.jinit_MeteredGameObject(bufferedImage_l, minX, maxX, y)
        Self.jfields_MagicGameObject()
        Return Self
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append(Self.MP_LABEL_MagicGameObject)
        stringBuffer.append(Super.toString())
        Return stringBuffer.toString()
    End Method
End Type

Type MagicGameObject_S
    Global jinst:MagicGameObject_S

    Function jc:MagicGameObject_S()
        If jinst = Null Then
            jinst = New MagicGameObject_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

