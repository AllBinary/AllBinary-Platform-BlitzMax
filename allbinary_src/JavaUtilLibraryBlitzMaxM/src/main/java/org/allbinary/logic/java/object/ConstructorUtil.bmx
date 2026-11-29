' Generated Code Do Not Modify
' package org.allbinary.logic.java.anyType
' juses StringMaker Constructor CommonSeps

Type ConstructorUtil Extends JObject
    

    Method jinit_ConstructorUtil:ConstructorUtil()
        Return Self
    End Method
End Type

Type ConstructorUtil_S
    Global jinst:ConstructorUtil_S

    Function jc:ConstructorUtil_S()
        If jinst = Null Then
            jinst = New ConstructorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function viewAll:String(myClass:String, lineBreak:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local constructor_l:Constructor[] = myClass.getConstructors()
        stringBuffer.append("Constructors: ")
        stringBuffer.append(lineBreak)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < constructor_l.Length
            stringBuffer.append(ConstructorUtil_S.view(constructor_l[index], lineBreak))
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Function
    

    Function view:String(constructor_l:Constructor, lineBreak:String)
        If constructor_l <> Null Then
            Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(constructor_l.getName())
            Local classes:String[] = constructor_l.getParameterTypes()
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < classes.Length
                stringBuffer.append(commonSeps_l.SPACE)
                stringBuffer.append(classes[index].getName())
                stringBuffer.append(commonSeps_l.COLON)
                stringBuffer.appendint(index)
                    index :+ 1
                Wend
            End If
            stringBuffer.append(lineBreak)
            Return stringBuffer.toString()
        Else
            Return "Constructor Null"
        End If
        Return ""
    End Function
End Type

