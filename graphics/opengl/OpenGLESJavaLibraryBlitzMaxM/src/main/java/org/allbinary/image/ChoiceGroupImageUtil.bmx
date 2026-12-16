' Generated Code Do Not Modify
' package org.allbinary.image
' juses Features ChoiceGroupImageFactory Image OpenGLFeatureFactory PreResourceImageUtil GL Graphics

Type ChoiceGroupImageUtil Extends JObject

    Method jinit_ChoiceGroupImageUtil:ChoiceGroupImageUtil()
        Return Self
    End Method
    

    Method init()
        Local features_l:Features = Features(Features_S.getInstance())
        Local choiceGroupFactory:ChoiceGroupImageFactory = ChoiceGroupImageFactory(ChoiceGroupImageFactory_S.getInstance())
        Local imageArray:Image[] = choiceGroupFactory.getImageArray()
        If features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL) Then
            Local preResourceImageUtil_l:PreResourceImageUtil = PreResourceImageUtil(PreResourceImageUtil_S.getInstance())
            Local size:Int = imageArray.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                imageArray[index] = preResourceImageUtil_l.encapsulate(imageArray[index])
                    index :+ 1
                Wend
            End If
            choiceGroupFactory.init(imageArray)
        End If
    End Method
    

    Method update(gl_l:GL)
        Local features_l:Features = Features(Features_S.getInstance())
        Local choiceGroupFactory:ChoiceGroupImageFactory = ChoiceGroupImageFactory(ChoiceGroupImageFactory_S.getInstance())
        Local imageArray:Image[] = choiceGroupFactory.getImageArray()
        If features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL) Then
            Local preResourceImageUtil_l:PreResourceImageUtil = PreResourceImageUtil(PreResourceImageUtil_S.getInstance())
            Local size:Int = imageArray.Length
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                preResourceImageUtil_l.updateGL(gl_l, imageArray[index])
                    index :+ 1
                Wend
            End If
        End If
        choiceGroupFactory.init(imageArray)
    End Method
    

    Method update(graphics_l:Graphics)
        Local features_l:Features = Features(Features_S.getInstance())
        Local choiceGroupFactory:ChoiceGroupImageFactory = ChoiceGroupImageFactory(ChoiceGroupImageFactory_S.getInstance())
        Local imageArray:Image[] = choiceGroupFactory.getImageArray()
        If features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL) Then
            Local preResourceImageUtil_l:PreResourceImageUtil = PreResourceImageUtil(PreResourceImageUtil_S.getInstance())
            Local size:Int = imageArray.Length
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                preResourceImageUtil_l.update(graphics_l, imageArray[index])
                    index :+ 1
                Wend
            End If
        End If
        choiceGroupFactory.init(imageArray)
    End Method
End Type

Type ChoiceGroupImageUtil_S
    Global jinst:ChoiceGroupImageUtil_S
    Field instance:ChoiceGroupImageUtil

    Function jc:ChoiceGroupImageUtil_S()
        If jinst = Null Then
            jinst = New ChoiceGroupImageUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ChoiceGroupImageUtil.jinit_ChoiceGroupImageUtil()
    End Method
    

    Function getInstance:ChoiceGroupImageUtil()
        Return ChoiceGroupImageUtil_S.jc().instance
    End Function
End Type

