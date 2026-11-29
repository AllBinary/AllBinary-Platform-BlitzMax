' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses OpenGLFeatureFactory Features BasicArrayListD BasicArrayList GameFeatureChoiceGroups

Type OpenGLOptions Extends JObject

    Method jinit_OpenGLOptions:OpenGLOptions()
        Return Self
    End Method
    

    Method init()
        Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
        If Features_S.getInstance().isFeature(openGLFeatureFactory_l.OPENGL_OPTIONS) Then
            Local openGLMultipleList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            openGLMultipleList.add(openGLFeatureFactory_l.OPENGL)
            GameFeatureChoiceGroups_S.getMultipleInstance().add("OpenGL (Complete Restart)", openGLMultipleList)
            Local openGLVersionSelectorMultipleList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            openGLVersionSelectorMultipleList.add(openGLFeatureFactory_l.OPENGL_AUTO_SELECT)
            openGLVersionSelectorMultipleList.add(openGLFeatureFactory_l.OPENGL_MINIMUM)
            GameFeatureChoiceGroups_S.getExclusiveInstance().add("OpenGL Version Selector", openGLVersionSelectorMultipleList)
            Local openGLImageColorMultipleList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            openGLImageColorMultipleList.add(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444)
            openGLImageColorMultipleList.add(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_8888)
            GameFeatureChoiceGroups_S.getExclusiveInstance().add("OpenGL Image Color RGBA", openGLImageColorMultipleList)
        End If
    End Method
End Type

Type OpenGLOptions_S
    Global jinst:OpenGLOptions_S

    Function jc:OpenGLOptions_S()
        If jinst = Null Then
            jinst = New OpenGLOptions_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

