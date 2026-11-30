{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
module ColorAtActionScriptConditionJPanel (module ColorAtActionScriptConditionJPanel, module JPanel) where

import JPanel hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, set, set_super, set_impl, update, update_super, update_impl, getColorAtXJTextField, getColorAtXJTextField_super, getColorAtXJTextField_impl, setColorAtXJTextField, setColorAtXJTextField_super, setColorAtXJTextField_impl, getColorAtYJTextField, getColorAtYJTextField_super, getColorAtYJTextField_impl, setColorAtYJTextField, setColorAtYJTextField_super, setColorAtYJTextField_impl, getMaxBlueJTextField, getMaxBlueJTextField_super, getMaxBlueJTextField_impl, setMaxBlueJTextField, setMaxBlueJTextField_super, setMaxBlueJTextField_impl, getMaxGreenJTextField, getMaxGreenJTextField_super, getMaxGreenJTextField_impl, setMaxGreenJTextField, setMaxGreenJTextField_super, setMaxGreenJTextField_impl, getMaxRedJTextField, getMaxRedJTextField_super, getMaxRedJTextField_impl, setMaxRedJTextField, setMaxRedJTextField_super, setMaxRedJTextField_impl, getMinBlueJTextField, getMinBlueJTextField_super, getMinBlueJTextField_impl, setMinBlueJTextField, setMinBlueJTextField_super, setMinBlueJTextField_impl, getMinGreenJTextField, getMinGreenJTextField_super, getMinGreenJTextField_impl, setMinGreenJTextField, setMinGreenJTextField_super, setMinGreenJTextField_impl, getMinRedJTextField, getMinRedJTextField_super, getMinRedJTextField_impl, setMinRedJTextField, setMinRedJTextField_super, setMinRedJTextField_impl, getYJLabel, getYJLabel_super, getYJLabel_impl, setYJLabel, setYJLabel_super, setYJLabel_impl, getColorAtActionJDialog, getColorAtActionJDialog_super, getColorAtActionJDialog_impl, setColorAtActionJDialog, setColorAtActionJDialog_super, setColorAtActionJDialog_impl, initComponents, initComponents_super, initComponents_impl, okJButtonActionPerformed, okJButtonActionPerformed_super, okJButtonActionPerformed_impl, colorAtActionJButtonActionPerformed, colorAtActionJButtonActionPerformed_super, colorAtActionJButtonActionPerformed_impl, logUtil, commonStrings, colorAtActionScriptConditionInterface, blueJLabel, colorAtActionJButton, colorAtActionJDialog, colorAtXJTextField, colorAtYJTextField, colorRangeJLabel, greenJLabel, jLabel1, locationJLabel, maxBlueJTextField, maxGreenJTextField, maxJLabel, maxRedJTextField, minBlueJTextField, minGreenJTextField, minJLabel, minRedJTextField, okJButton, redJLabel, titleJLabel, xJLabel, yJLabel)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified ColorAtActionScriptConditionInterface -- same package or java.lang
import qualified Point -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringValidationUtil -- org.allbinary.logic.string.StringValidationUtil
import qualified ColorRangeInterface -- org.allbinary.media.image.analysis.ColorRangeInterface
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified Dimension -- java.awt.Dimension
import qualified ActionEvent -- java.awt.event.ActionEvent
import qualified ActionListener -- java.awt.event.ActionListener
import qualified GroupLayout -- javax.swing.GroupLayout
import qualified JButton -- javax.swing.JButton
import qualified JDialog -- javax.swing.JDialog
import qualified JLabel -- javax.swing.JLabel
import qualified JPanel -- javax.swing.JPanel
import qualified JTextField -- javax.swing.JTextField
import qualified LayoutStyle -- javax.swing.LayoutStyle

default (Int, Int64, Double)

data ColorAtActionScriptConditionJPanel = ColorAtActionScriptConditionJPanel
    { header_ :: JavaHeader
    , base :: JPanel.JPanel
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , colorAtActionScriptConditionInterface :: IORef (ColorAtActionScriptConditionInterface.ColorAtActionScriptConditionInterface)
    , blueJLabel :: IORef (JLabel.JLabel)
    , colorAtActionJButton :: IORef (JButton.JButton)
    , colorAtActionJDialog :: IORef (JDialog.JDialog)
    , colorAtXJTextField :: IORef (JTextField.JTextField)
    , colorAtYJTextField :: IORef (JTextField.JTextField)
    , colorRangeJLabel :: IORef (JLabel.JLabel)
    , greenJLabel :: IORef (JLabel.JLabel)
    , jLabel1 :: IORef (JLabel.JLabel)
    , locationJLabel :: IORef (JLabel.JLabel)
    , maxBlueJTextField :: IORef (JTextField.JTextField)
    , maxGreenJTextField :: IORef (JTextField.JTextField)
    , maxJLabel :: IORef (JLabel.JLabel)
    , maxRedJTextField :: IORef (JTextField.JTextField)
    , minBlueJTextField :: IORef (JTextField.JTextField)
    , minGreenJTextField :: IORef (JTextField.JTextField)
    , minJLabel :: IORef (JLabel.JLabel)
    , minRedJTextField :: IORef (JTextField.JTextField)
    , okJButton :: IORef (JButton.JButton)
    , redJLabel :: IORef (JLabel.JLabel)
    , titleJLabel :: IORef (JLabel.JLabel)
    , xJLabel :: IORef (JLabel.JLabel)
    , yJLabel :: IORef (JLabel.JLabel)
    }

instance JavaNull ColorAtActionScriptConditionJPanel where
    javaNull = javaNullRecord "ColorAtActionScriptConditionJPanel"

instance JavaEquals ColorAtActionScriptConditionJPanel where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ColorAtActionScriptConditionJPanel where
    (==) = jrecordEquals

instance JavaObjectClass ColorAtActionScriptConditionJPanel where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (JPanel.JPanel) a => JavaFieldOf.JFieldOf n ColorAtActionScriptConditionJPanel a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.commonStrings

instance (a ~ (ColorAtActionScriptConditionInterface.ColorAtActionScriptConditionInterface)) => JavaFieldOf.JFieldOf "colorAtActionScriptConditionInterface" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.colorAtActionScriptConditionInterface

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "blueJLabel" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.blueJLabel

instance (a ~ (JButton.JButton)) => JavaFieldOf.JFieldOf "colorAtActionJButton" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.colorAtActionJButton

instance (a ~ (JDialog.JDialog)) => JavaFieldOf.JFieldOf "colorAtActionJDialog" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.colorAtActionJDialog

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "colorAtXJTextField" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.colorAtXJTextField

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "colorAtYJTextField" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.colorAtYJTextField

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "colorRangeJLabel" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.colorRangeJLabel

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "greenJLabel" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.greenJLabel

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "jLabel1" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.jLabel1

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "locationJLabel" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.locationJLabel

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "maxBlueJTextField" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.maxBlueJTextField

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "maxGreenJTextField" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.maxGreenJTextField

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "maxJLabel" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.maxJLabel

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "maxRedJTextField" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.maxRedJTextField

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "minBlueJTextField" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.minBlueJTextField

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "minGreenJTextField" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.minGreenJTextField

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "minJLabel" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.minJLabel

instance (a ~ (JTextField.JTextField)) => JavaFieldOf.JFieldOf "minRedJTextField" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.minRedJTextField

instance (a ~ (JButton.JButton)) => JavaFieldOf.JFieldOf "okJButton" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.okJButton

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "redJLabel" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.redJLabel

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "titleJLabel" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.titleJLabel

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "xJLabel" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.xJLabel

instance (a ~ (JLabel.JLabel)) => JavaFieldOf.JFieldOf "yJLabel" ColorAtActionScriptConditionJPanel a where
    jfieldOf object = object.yJLabel

newRecord_ :: IO ColorAtActionScriptConditionJPanel
newRecord_ = do
    base <- JPanel.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    colorAtActionScriptConditionInterface <- newIORef javaNull
    blueJLabel <- newIORef javaNull
    colorAtActionJButton <- newIORef javaNull
    colorAtActionJDialog <- newIORef javaNull
    colorAtXJTextField <- newIORef javaNull
    colorAtYJTextField <- newIORef javaNull
    colorRangeJLabel <- newIORef javaNull
    greenJLabel <- newIORef javaNull
    jLabel1 <- newIORef javaNull
    locationJLabel <- newIORef javaNull
    maxBlueJTextField <- newIORef javaNull
    maxGreenJTextField <- newIORef javaNull
    maxJLabel <- newIORef javaNull
    maxRedJTextField <- newIORef javaNull
    minBlueJTextField <- newIORef javaNull
    minGreenJTextField <- newIORef javaNull
    minJLabel <- newIORef javaNull
    minRedJTextField <- newIORef javaNull
    okJButton <- newIORef javaNull
    redJLabel <- newIORef javaNull
    titleJLabel <- newIORef javaNull
    xJLabel <- newIORef javaNull
    yJLabel <- newIORef javaNull
    let this = ColorAtActionScriptConditionJPanel header_ base logUtil commonStrings colorAtActionScriptConditionInterface blueJLabel colorAtActionJButton colorAtActionJDialog colorAtXJTextField colorAtYJTextField colorRangeJLabel greenJLabel jLabel1 locationJLabel maxBlueJTextField maxGreenJTextField maxJLabel maxRedJTextField minBlueJTextField minGreenJTextField minJLabel minRedJTextField okJButton redJLabel titleJLabel xJLabel yJLabel
    jregisterLevel header_ this
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "getColorAtXJTextField" (\() -> getColorAtXJTextField_impl this)
    jregisterMethod header_ "setColorAtXJTextField" (\() -> setColorAtXJTextField_impl this)
    jregisterMethod header_ "getColorAtYJTextField" (\() -> getColorAtYJTextField_impl this)
    jregisterMethod header_ "setColorAtYJTextField" (\() -> setColorAtYJTextField_impl this)
    jregisterMethod header_ "getMaxBlueJTextField" (\() -> getMaxBlueJTextField_impl this)
    jregisterMethod header_ "setMaxBlueJTextField" (\() -> setMaxBlueJTextField_impl this)
    jregisterMethod header_ "getMaxGreenJTextField" (\() -> getMaxGreenJTextField_impl this)
    jregisterMethod header_ "setMaxGreenJTextField" (\() -> setMaxGreenJTextField_impl this)
    jregisterMethod header_ "getMaxRedJTextField" (\() -> getMaxRedJTextField_impl this)
    jregisterMethod header_ "setMaxRedJTextField" (\() -> setMaxRedJTextField_impl this)
    jregisterMethod header_ "getMinBlueJTextField" (\() -> getMinBlueJTextField_impl this)
    jregisterMethod header_ "setMinBlueJTextField" (\() -> setMinBlueJTextField_impl this)
    jregisterMethod header_ "getMinGreenJTextField" (\() -> getMinGreenJTextField_impl this)
    jregisterMethod header_ "setMinGreenJTextField" (\() -> setMinGreenJTextField_impl this)
    jregisterMethod header_ "getMinRedJTextField" (\() -> getMinRedJTextField_impl this)
    jregisterMethod header_ "setMinRedJTextField" (\() -> setMinRedJTextField_impl this)
    jregisterMethod header_ "getYJLabel" (\() -> getYJLabel_impl this)
    jregisterMethod header_ "setYJLabel" (\() -> setYJLabel_impl this)
    jregisterMethod header_ "getColorAtActionJDialog" (\() -> getColorAtActionJDialog_impl this)
    jregisterMethod header_ "setColorAtActionJDialog" (\() -> setColorAtActionJDialog_impl this)
    jregisterMethod header_ "initComponents" (\() -> initComponents_impl this)
    jregisterMethod header_ "okJButtonActionPerformed" (\() -> okJButtonActionPerformed_impl this)
    jregisterMethod header_ "colorAtActionJButtonActionPerformed" (\() -> colorAtActionJButtonActionPerformed_impl this)
    pure this

initFields_ :: ColorAtActionScriptConditionJPanel -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_1 :: ColorAtActionScriptConditionInterface.ColorAtActionScriptConditionInterface -> IO ColorAtActionScriptConditionJPanel
new_1 colorAtActionScriptConditionInterface = do
    this <- newRecord_
    init_1 this colorAtActionScriptConditionInterface
    pure this

init_1 :: ColorAtActionScriptConditionJPanel -> ColorAtActionScriptConditionInterface.ColorAtActionScriptConditionInterface -> IO ()
init_1 this colorAtActionScriptConditionInterface = do
        JPanel.init_ this.base
        initFields_ this
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        Control.Monad.void (ColorAtActionScriptConditionJPanel.initComponents this)
        jset (this).colorAtActionScriptConditionInterface (colorAtActionScriptConditionInterface)
        Control.Monad.void (ColorAtActionScriptConditionJPanel.set this)
        pure ()


set :: (JavaObjectClass this_) => this_ -> IO (())
set object_ = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

set_super :: (JavaObjectClass this_) => this_ -> IO (())
set_super object_ = (set_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

set_impl :: ColorAtActionScriptConditionJPanel -> IO (())
set_impl this = do
        colorRangeInterface <- (ColorAtActionScriptConditionInterface.getColorRangeInterface ((jget (this).colorAtActionScriptConditionInterface)))
        Control.Monad.void (JTextField.setText ((jio (ColorAtActionScriptConditionJPanel.getMinRedJTextField this))) (javaToString (jio (ColorRangeInterface.getMinRed colorRangeInterface))))
        Control.Monad.void (JTextField.setText ((jio (ColorAtActionScriptConditionJPanel.getMaxRedJTextField this))) (javaToString (jio (ColorRangeInterface.getMaxRed colorRangeInterface))))
        Control.Monad.void (JTextField.setText ((jio (ColorAtActionScriptConditionJPanel.getMinGreenJTextField this))) (javaToString (jio (ColorRangeInterface.getMinGreen colorRangeInterface))))
        Control.Monad.void (JTextField.setText ((jio (ColorAtActionScriptConditionJPanel.getMaxGreenJTextField this))) (javaToString (jio (ColorRangeInterface.getMaxGreen colorRangeInterface))))
        Control.Monad.void (JTextField.setText ((jio (ColorAtActionScriptConditionJPanel.getMinBlueJTextField this))) (javaToString (jio (ColorRangeInterface.getMinBlue colorRangeInterface))))
        Control.Monad.void (JTextField.setText ((jio (ColorAtActionScriptConditionJPanel.getMaxBlueJTextField this))) (javaToString (jio (ColorRangeInterface.getMaxBlue colorRangeInterface))))
        Control.Monad.void (JTextField.setText ((jio (ColorAtActionScriptConditionJPanel.getColorAtXJTextField this))) (javaToString (jget ((jio (ColorAtActionScriptConditionInterface.getPoint ((jget (this).colorAtActionScriptConditionInterface))))).x)))
        Control.Monad.void (JTextField.setText ((jio (ColorAtActionScriptConditionJPanel.getColorAtYJTextField this))) (javaToString (jget ((jio (ColorAtActionScriptConditionInterface.getPoint ((jget (this).colorAtActionScriptConditionInterface))))).y)))
        Control.Monad.void (ColorAtActionScriptConditionInterface.log ((jget (this).colorAtActionScriptConditionInterface)))
        pure ()


update :: (JavaObjectClass this_) => this_ -> IO (())
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (())
update_super object_ = (update_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

update_impl :: ColorAtActionScriptConditionJPanel -> IO (())
update_impl this = do
        colorRangeInterface <- (ColorAtActionScriptConditionInterface.getColorRangeInterface ((jget (this).colorAtActionScriptConditionInterface)))
        Control.Monad.void (ColorRangeInterface.setMinRed colorRangeInterface ((jio (JTextField.getText ((jio (ColorAtActionScriptConditionJPanel.getMinRedJTextField this)))))))
        Control.Monad.void (ColorRangeInterface.setMaxRed colorRangeInterface ((jio (JTextField.getText ((jio (ColorAtActionScriptConditionJPanel.getMaxRedJTextField this)))))))
        Control.Monad.void (ColorRangeInterface.setMinGreen colorRangeInterface ((jio (JTextField.getText ((jio (ColorAtActionScriptConditionJPanel.getMinGreenJTextField this)))))))
        Control.Monad.void (ColorRangeInterface.setMaxGreen colorRangeInterface ((jio (JTextField.getText ((jio (ColorAtActionScriptConditionJPanel.getMaxGreenJTextField this)))))))
        Control.Monad.void (ColorRangeInterface.setMinBlue colorRangeInterface ((jio (JTextField.getText ((jio (ColorAtActionScriptConditionJPanel.getMinBlueJTextField this)))))))
        Control.Monad.void (ColorRangeInterface.setMaxBlue colorRangeInterface ((jio (JTextField.getText ((jio (ColorAtActionScriptConditionJPanel.getMaxBlueJTextField this)))))))
        xString <- (JTextField.getText ((jio (ColorAtActionScriptConditionJPanel.getColorAtXJTextField this))))
        when ((Prelude.not (jio (StringValidationUtil.isEmpty ((jio (StringValidationUtil.getInstance))) xString))) && (jio (StringValidationUtil.isNumber ((jio (StringValidationUtil.getInstance))) xString))) $ do
            assignedValue <- (jparseInt xString)
            jset ((jio (ColorAtActionScriptConditionInterface.getPoint ((jget (this).colorAtActionScriptConditionInterface))))).x (assignedValue)
        yString <- (JTextField.getText ((jio (ColorAtActionScriptConditionJPanel.getColorAtYJTextField this))))
        when ((Prelude.not (jio (StringValidationUtil.isEmpty ((jio (StringValidationUtil.getInstance))) yString))) && (jio (StringValidationUtil.isNumber ((jio (StringValidationUtil.getInstance))) yString))) $ do
            assignedValue <- (jparseInt xString)
            jset ((jio (ColorAtActionScriptConditionInterface.getPoint ((jget (this).colorAtActionScriptConditionInterface))))).y (assignedValue)
        Control.Monad.void (ColorAtActionScriptConditionInterface.log ((jget (this).colorAtActionScriptConditionInterface)))
        pure ()


getColorAtXJTextField :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getColorAtXJTextField object_ = jmethod object_ "getColorAtXJTextField" (\() -> (getColorAtXJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

getColorAtXJTextField_super :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getColorAtXJTextField_super object_ = (getColorAtXJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

getColorAtXJTextField_impl :: ColorAtActionScriptConditionJPanel -> IO (JTextField.JTextField)
getColorAtXJTextField_impl this = do
        jpure ((jget (this).colorAtXJTextField))


setColorAtXJTextField :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setColorAtXJTextField object_ a1 = jmethod object_ "setColorAtXJTextField" (\() -> (setColorAtXJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

setColorAtXJTextField_super :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setColorAtXJTextField_super object_ a1 = (setColorAtXJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

setColorAtXJTextField_impl :: ColorAtActionScriptConditionJPanel -> JTextField.JTextField -> IO (())
setColorAtXJTextField_impl this colorAtXJTextField = do
        jset (this).colorAtXJTextField (colorAtXJTextField)
        pure ()


getColorAtYJTextField :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getColorAtYJTextField object_ = jmethod object_ "getColorAtYJTextField" (\() -> (getColorAtYJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

getColorAtYJTextField_super :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getColorAtYJTextField_super object_ = (getColorAtYJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

getColorAtYJTextField_impl :: ColorAtActionScriptConditionJPanel -> IO (JTextField.JTextField)
getColorAtYJTextField_impl this = do
        jpure ((jget (this).colorAtYJTextField))


setColorAtYJTextField :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setColorAtYJTextField object_ a1 = jmethod object_ "setColorAtYJTextField" (\() -> (setColorAtYJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

setColorAtYJTextField_super :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setColorAtYJTextField_super object_ a1 = (setColorAtYJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

setColorAtYJTextField_impl :: ColorAtActionScriptConditionJPanel -> JTextField.JTextField -> IO (())
setColorAtYJTextField_impl this colorAtYJTextField = do
        jset (this).colorAtYJTextField (colorAtYJTextField)
        pure ()


getMaxBlueJTextField :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMaxBlueJTextField object_ = jmethod object_ "getMaxBlueJTextField" (\() -> (getMaxBlueJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

getMaxBlueJTextField_super :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMaxBlueJTextField_super object_ = (getMaxBlueJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

getMaxBlueJTextField_impl :: ColorAtActionScriptConditionJPanel -> IO (JTextField.JTextField)
getMaxBlueJTextField_impl this = do
        jpure ((jget (this).maxBlueJTextField))


setMaxBlueJTextField :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMaxBlueJTextField object_ a1 = jmethod object_ "setMaxBlueJTextField" (\() -> (setMaxBlueJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

setMaxBlueJTextField_super :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMaxBlueJTextField_super object_ a1 = (setMaxBlueJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

setMaxBlueJTextField_impl :: ColorAtActionScriptConditionJPanel -> JTextField.JTextField -> IO (())
setMaxBlueJTextField_impl this maxBlueJTextField = do
        jset (this).maxBlueJTextField (maxBlueJTextField)
        pure ()


getMaxGreenJTextField :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMaxGreenJTextField object_ = jmethod object_ "getMaxGreenJTextField" (\() -> (getMaxGreenJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

getMaxGreenJTextField_super :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMaxGreenJTextField_super object_ = (getMaxGreenJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

getMaxGreenJTextField_impl :: ColorAtActionScriptConditionJPanel -> IO (JTextField.JTextField)
getMaxGreenJTextField_impl this = do
        jpure ((jget (this).maxGreenJTextField))


setMaxGreenJTextField :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMaxGreenJTextField object_ a1 = jmethod object_ "setMaxGreenJTextField" (\() -> (setMaxGreenJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

setMaxGreenJTextField_super :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMaxGreenJTextField_super object_ a1 = (setMaxGreenJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

setMaxGreenJTextField_impl :: ColorAtActionScriptConditionJPanel -> JTextField.JTextField -> IO (())
setMaxGreenJTextField_impl this maxGreenJTextField = do
        jset (this).maxGreenJTextField (maxGreenJTextField)
        pure ()


getMaxRedJTextField :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMaxRedJTextField object_ = jmethod object_ "getMaxRedJTextField" (\() -> (getMaxRedJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

getMaxRedJTextField_super :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMaxRedJTextField_super object_ = (getMaxRedJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

getMaxRedJTextField_impl :: ColorAtActionScriptConditionJPanel -> IO (JTextField.JTextField)
getMaxRedJTextField_impl this = do
        jpure ((jget (this).maxRedJTextField))


setMaxRedJTextField :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMaxRedJTextField object_ a1 = jmethod object_ "setMaxRedJTextField" (\() -> (setMaxRedJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

setMaxRedJTextField_super :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMaxRedJTextField_super object_ a1 = (setMaxRedJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

setMaxRedJTextField_impl :: ColorAtActionScriptConditionJPanel -> JTextField.JTextField -> IO (())
setMaxRedJTextField_impl this maxRedJTextField = do
        jset (this).maxRedJTextField (maxRedJTextField)
        pure ()


getMinBlueJTextField :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMinBlueJTextField object_ = jmethod object_ "getMinBlueJTextField" (\() -> (getMinBlueJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

getMinBlueJTextField_super :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMinBlueJTextField_super object_ = (getMinBlueJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

getMinBlueJTextField_impl :: ColorAtActionScriptConditionJPanel -> IO (JTextField.JTextField)
getMinBlueJTextField_impl this = do
        jpure ((jget (this).minBlueJTextField))


setMinBlueJTextField :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMinBlueJTextField object_ a1 = jmethod object_ "setMinBlueJTextField" (\() -> (setMinBlueJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

setMinBlueJTextField_super :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMinBlueJTextField_super object_ a1 = (setMinBlueJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

setMinBlueJTextField_impl :: ColorAtActionScriptConditionJPanel -> JTextField.JTextField -> IO (())
setMinBlueJTextField_impl this minBlueJTextField = do
        jset (this).minBlueJTextField (minBlueJTextField)
        pure ()


getMinGreenJTextField :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMinGreenJTextField object_ = jmethod object_ "getMinGreenJTextField" (\() -> (getMinGreenJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

getMinGreenJTextField_super :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMinGreenJTextField_super object_ = (getMinGreenJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

getMinGreenJTextField_impl :: ColorAtActionScriptConditionJPanel -> IO (JTextField.JTextField)
getMinGreenJTextField_impl this = do
        jpure ((jget (this).minGreenJTextField))


setMinGreenJTextField :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMinGreenJTextField object_ a1 = jmethod object_ "setMinGreenJTextField" (\() -> (setMinGreenJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

setMinGreenJTextField_super :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMinGreenJTextField_super object_ a1 = (setMinGreenJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

setMinGreenJTextField_impl :: ColorAtActionScriptConditionJPanel -> JTextField.JTextField -> IO (())
setMinGreenJTextField_impl this minGreenJTextField = do
        jset (this).minGreenJTextField (minGreenJTextField)
        pure ()


getMinRedJTextField :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMinRedJTextField object_ = jmethod object_ "getMinRedJTextField" (\() -> (getMinRedJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

getMinRedJTextField_super :: (JavaObjectClass this_) => this_ -> IO (JTextField.JTextField)
getMinRedJTextField_super object_ = (getMinRedJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

getMinRedJTextField_impl :: ColorAtActionScriptConditionJPanel -> IO (JTextField.JTextField)
getMinRedJTextField_impl this = do
        jpure ((jget (this).minRedJTextField))


setMinRedJTextField :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMinRedJTextField object_ a1 = jmethod object_ "setMinRedJTextField" (\() -> (setMinRedJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

setMinRedJTextField_super :: (JavaObjectClass this_) => this_ -> JTextField.JTextField -> IO (())
setMinRedJTextField_super object_ a1 = (setMinRedJTextField_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

setMinRedJTextField_impl :: ColorAtActionScriptConditionJPanel -> JTextField.JTextField -> IO (())
setMinRedJTextField_impl this minRedJTextField = do
        jset (this).minRedJTextField (minRedJTextField)
        pure ()


getYJLabel :: (JavaObjectClass this_) => this_ -> IO (JLabel.JLabel)
getYJLabel object_ = jmethod object_ "getYJLabel" (\() -> (getYJLabel_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

getYJLabel_super :: (JavaObjectClass this_) => this_ -> IO (JLabel.JLabel)
getYJLabel_super object_ = (getYJLabel_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

getYJLabel_impl :: ColorAtActionScriptConditionJPanel -> IO (JLabel.JLabel)
getYJLabel_impl this = do
        jpure ((jget (this).yJLabel))


setYJLabel :: (JavaObjectClass this_) => this_ -> JLabel.JLabel -> IO (())
setYJLabel object_ a1 = jmethod object_ "setYJLabel" (\() -> (setYJLabel_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

setYJLabel_super :: (JavaObjectClass this_) => this_ -> JLabel.JLabel -> IO (())
setYJLabel_super object_ a1 = (setYJLabel_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

setYJLabel_impl :: ColorAtActionScriptConditionJPanel -> JLabel.JLabel -> IO (())
setYJLabel_impl this yJLabel = do
        jset (this).yJLabel (yJLabel)
        pure ()


getColorAtActionJDialog :: (JavaObjectClass this_) => this_ -> IO (JDialog.JDialog)
getColorAtActionJDialog object_ = jmethod object_ "getColorAtActionJDialog" (\() -> (getColorAtActionJDialog_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

getColorAtActionJDialog_super :: (JavaObjectClass this_) => this_ -> IO (JDialog.JDialog)
getColorAtActionJDialog_super object_ = (getColorAtActionJDialog_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

getColorAtActionJDialog_impl :: ColorAtActionScriptConditionJPanel -> IO (JDialog.JDialog)
getColorAtActionJDialog_impl this = do
        jpure ((jget (this).colorAtActionJDialog))


setColorAtActionJDialog :: (JavaObjectClass this_) => this_ -> JDialog.JDialog -> IO (())
setColorAtActionJDialog object_ a1 = jmethod object_ "setColorAtActionJDialog" (\() -> (setColorAtActionJDialog_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

setColorAtActionJDialog_super :: (JavaObjectClass this_) => this_ -> JDialog.JDialog -> IO (())
setColorAtActionJDialog_super object_ a1 = (setColorAtActionJDialog_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

setColorAtActionJDialog_impl :: ColorAtActionScriptConditionJPanel -> JDialog.JDialog -> IO (())
setColorAtActionJDialog_impl this colorAtActionJDialog = do
        jset (this).colorAtActionJDialog (colorAtActionJDialog)
        pure ()


initComponents :: (JavaObjectClass this_) => this_ -> IO (())
initComponents object_ = jmethod object_ "initComponents" (\() -> (initComponents_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) ()

initComponents_super :: (JavaObjectClass this_) => this_ -> IO (())
initComponents_super object_ = (initComponents_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))

initComponents_impl :: ColorAtActionScriptConditionJPanel -> IO (())
initComponents_impl this = do
        assignedValue <- (JDialog.new_)
        jset (this).colorAtActionJDialog (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).titleJLabel (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).locationJLabel (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).colorAtXJTextField (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).xJLabel (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).yJLabel (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).colorAtYJTextField (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).colorRangeJLabel (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).redJLabel (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).minJLabel (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).maxJLabel (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).greenJLabel (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).blueJLabel (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).minRedJTextField (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).maxRedJTextField (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).maxGreenJTextField (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).minBlueJTextField (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).maxBlueJTextField (assignedValue)
        assignedValue <- (JButton.new_)
        jset (this).okJButton (assignedValue)
        assignedValue <- (JTextField.new_)
        jset (this).minGreenJTextField (assignedValue)
        assignedValue <- (JButton.new_)
        jset (this).colorAtActionJButton (assignedValue)
        assignedValue <- (JLabel.new_)
        jset (this).jLabel1 (assignedValue)
        Control.Monad.void (JDialog.setMinimumSize ((jget (this).colorAtActionJDialog)) (jio (Dimension.new_2 350 250)))
        Control.Monad.void (JLabel.setText ((jget (this).titleJLabel)) "              Color At Action Options            ")
        Control.Monad.void (JLabel.setText ((jget (this).locationJLabel)) "Location:")
        Control.Monad.void (JLabel.setText ((jget (this).xJLabel)) "X:")
        Control.Monad.void (JLabel.setText ((jget (this).yJLabel)) "Y:")
        Control.Monad.void (JLabel.setText ((jget (this).colorRangeJLabel)) "Color Range")
        Control.Monad.void (JLabel.setText ((jget (this).redJLabel)) "Red:")
        Control.Monad.void (JLabel.setText ((jget (this).minJLabel)) "Minimum")
        Control.Monad.void (JLabel.setText ((jget (this).maxJLabel)) "Maximum")
        Control.Monad.void (JLabel.setText ((jget (this).greenJLabel)) "Green:")
        Control.Monad.void (JLabel.setText ((jget (this).blueJLabel)) "Blue:")
        Control.Monad.void (JButton.setText ((jget (this).okJButton)) "OK")
        Control.Monad.void (JButton.addActionListener ((jget (this).okJButton)) (jio (ActionListener.new_ >>= anonymousColorAtActionScriptConditionJPanel0_ this)))
        colorAtActionJDialogLayout <- (GroupLayout.new_1 (jio (JDialog.getContentPane ((jget (this).colorAtActionJDialog)))))
        Control.Monad.void (JDialog.setLayout ((jio (JDialog.getContentPane ((jget (this).colorAtActionJDialog))))) colorAtActionJDialogLayout)
        Control.Monad.void (GroupLayout.setHorizontalGroup colorAtActionJDialogLayout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addGroup ((jio (GroupLayout.addContainerGap ((jio (GroupLayout.createSequentialGroup colorAtActionJDialogLayout)))))) (jio (GroupLayout.addGroup ((jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.createSequentialGroup colorAtActionJDialogLayout))) (jio (GroupLayout.addGroup ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).tRAILING)))) (jget this.okJButton)))) (jio (GroupLayout.addGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addGroup ((jio (GroupLayout.createSequentialGroup colorAtActionJDialogLayout))) (jio (GroupLayout.addGroup ((jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).lEADING) False))) (jio (GroupLayout.addGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.createSequentialGroup colorAtActionJDialogLayout))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).lEADING)))) (jget this.blueJLabel)))) (jget this.greenJLabel)))) (jget this.redJLabel)))) (jget this.colorRangeJLabel)))))) 29 29 29))))) (jget (GroupLayout.alignment).tRAILING) (jio (GroupLayout.addGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup colorAtActionJDialogLayout))) (jget this.locationJLabel)))) (jget (LayoutStyle.componentPlacement).rELATED) (GroupLayout.dEFAULT_SIZE) (Prelude.maxBound :: Int16)))) (jget this.xJLabel)))) 18 18 18))))))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).lEADING)))) (jget this.minBlueJTextField) (GroupLayout.dEFAULT_SIZE) 40 (Prelude.maxBound :: Int16)))) (jget this.minGreenJTextField) (GroupLayout.dEFAULT_SIZE) 40 (Prelude.maxBound :: Int16)))) (jget this.minJLabel) (jget (GroupLayout.alignment).tRAILING) (GroupLayout.dEFAULT_SIZE) (GroupLayout.dEFAULT_SIZE) (Prelude.maxBound :: Int16)))) (jget this.minRedJTextField) (GroupLayout.dEFAULT_SIZE) 40 (Prelude.maxBound :: Int16)))) (jget this.colorAtXJTextField) (GroupLayout.dEFAULT_SIZE) 40 (Prelude.maxBound :: Int16)))))) 16 16 16))))))) 6 6 6))) (jget this.yJLabel)))) 24 24 24))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addGroup ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).tRAILING)))) (jget this.maxJLabel) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) (GroupLayout.dEFAULT_SIZE) (Prelude.maxBound :: Int16)))) (jget (GroupLayout.alignment).lEADING) (jio (GroupLayout.addGroup ((jio (GroupLayout.addGap ((jio (GroupLayout.createSequentialGroup colorAtActionJDialogLayout))) 1 1 1))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).lEADING) False))) (jget this.maxBlueJTextField) (jget (GroupLayout.alignment).tRAILING)))) (jget this.maxRedJTextField) (jget (GroupLayout.alignment).tRAILING) (GroupLayout.dEFAULT_SIZE) 43 (Prelude.maxBound :: Int16)))) (jget this.maxGreenJTextField) (jget (GroupLayout.alignment).tRAILING) (GroupLayout.pREFERRED_SIZE) 43 (GroupLayout.pREFERRED_SIZE)))))))) (jget this.colorAtYJTextField) (jget (GroupLayout.alignment).lEADING) (GroupLayout.dEFAULT_SIZE) 44 (Prelude.maxBound :: Int16)))))) 22 22 22))))) (jget (GroupLayout.alignment).tRAILING) (jio (GroupLayout.addGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup colorAtActionJDialogLayout))) (jget this.titleJLabel)))) 33 33 33)))))))))
        Control.Monad.void (GroupLayout.setVerticalGroup colorAtActionJDialogLayout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addContainerGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addContainerGap ((jio (GroupLayout.createSequentialGroup colorAtActionJDialogLayout)))))) (jget this.titleJLabel)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addGroup ((jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addGroup ((jio (GroupLayout.addGap ((jio (GroupLayout.createSequentialGroup colorAtActionJDialogLayout))) 15 15 15))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).bASELINE)))) (jget this.xJLabel)))) (jget this.locationJLabel)))) (jget this.colorAtXJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget this.yJLabel)))))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).bASELINE)))) (jget this.minJLabel)))) (jget this.colorRangeJLabel)))))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).bASELINE)))) (jget this.minRedJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget this.redJLabel)))))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).bASELINE)))) (jget this.greenJLabel)))) (jget this.minGreenJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup colorAtActionJDialogLayout (jget (GroupLayout.alignment).bASELINE)))) (jget this.blueJLabel)))) (jget this.minBlueJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))))) (jget (LayoutStyle.componentPlacement).rELATED) 17 (Prelude.maxBound :: Int16)))) (jget this.okJButton)))))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.addGap ((jio (GroupLayout.createSequentialGroup colorAtActionJDialogLayout))) 14 14 14))) (jget this.colorAtYJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.maxJLabel)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.maxRedJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.maxGreenJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))) (jget (LayoutStyle.componentPlacement).rELATED)))) (jget this.maxBlueJTextField) (GroupLayout.pREFERRED_SIZE) (GroupLayout.dEFAULT_SIZE) (GroupLayout.pREFERRED_SIZE)))))))))))))
        Control.Monad.void (JPanel.setPreferredSize this (jio (Dimension.new_2 100 0)))
        Control.Monad.void (JButton.setText ((jget (this).colorAtActionJButton)) "Edit")
        Control.Monad.void (JButton.addActionListener ((jget (this).colorAtActionJButton)) (jio (ActionListener.new_ >>= anonymousColorAtActionScriptConditionJPanel1_ this)))
        Control.Monad.void (JLabel.setText ((jget (this).jLabel1)) "Color At:")
        layout <- (GroupLayout.new_1 this)
        Control.Monad.void (JPanel.setLayout this layout)
        Control.Monad.void (GroupLayout.setHorizontalGroup layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addPreferredGap ((jio (GroupLayout.addComponent ((jio (GroupLayout.createSequentialGroup layout))) (jget this.jLabel1)))) (jget (LayoutStyle.componentPlacement).rELATED) 15 (Prelude.maxBound :: Int16)))) (jget this.colorAtActionJButton))))))
        Control.Monad.void (GroupLayout.setVerticalGroup layout (jio (GroupLayout.addGroup ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).lEADING)))) (jio (GroupLayout.addComponent ((jio (GroupLayout.addComponent ((jio (GroupLayout.createParallelGroup layout (jget (GroupLayout.alignment).bASELINE)))) (jget this.jLabel1)))) (jget this.colorAtActionJButton))))))
        pure ()


okJButtonActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
okJButtonActionPerformed object_ a1 = jmethod object_ "okJButtonActionPerformed" (\() -> (okJButtonActionPerformed_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

okJButtonActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
okJButtonActionPerformed_super object_ a1 = (okJButtonActionPerformed_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

okJButtonActionPerformed_impl :: ColorAtActionScriptConditionJPanel -> ActionEvent.ActionEvent -> IO (())
okJButtonActionPerformed_impl this evt = do
        Control.Monad.void (ColorAtActionScriptConditionJPanel.update this)
        Control.Monad.void (JDialog.setVisible ((jio (ColorAtActionScriptConditionJPanel.getColorAtActionJDialog this))) False)
        pure ()


colorAtActionJButtonActionPerformed :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
colorAtActionJButtonActionPerformed object_ a1 = jmethod object_ "colorAtActionJButtonActionPerformed" (\() -> (colorAtActionJButtonActionPerformed_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel))) () a1

colorAtActionJButtonActionPerformed_super :: (JavaObjectClass this_) => this_ -> ActionEvent.ActionEvent -> IO (())
colorAtActionJButtonActionPerformed_super object_ a1 = (colorAtActionJButtonActionPerformed_impl (javaCast object_ :: ColorAtActionScriptConditionJPanel)) a1

colorAtActionJButtonActionPerformed_impl :: ColorAtActionScriptConditionJPanel -> ActionEvent.ActionEvent -> IO (())
colorAtActionJButtonActionPerformed_impl this evt = do
        Control.Monad.void (JDialog.setVisible ((jio (ColorAtActionScriptConditionJPanel.getColorAtActionJDialog this))) True)
        pure ()


-- Java anonymous class new ActionListener() {...}
anonymousColorAtActionScriptConditionJPanel0_ (this :: ColorAtActionScriptConditionJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousColorAtActionScriptConditionJPanel0_actionPerformed this anonymous_)
    pure anonymous_

anonymousColorAtActionScriptConditionJPanel0_actionPerformed (this :: ColorAtActionScriptConditionJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ColorAtActionScriptConditionJPanel.okJButtonActionPerformed this evt)
                pure ()
 ) :: IO (())

-- Java anonymous class new ActionListener() {...}
anonymousColorAtActionScriptConditionJPanel1_ (this :: ColorAtActionScriptConditionJPanel) (anonymous_ :: ActionListener.ActionListener) = do
    jregisterMethod (jheaderOf anonymous_) "actionPerformed" (\() -> anonymousColorAtActionScriptConditionJPanel1_actionPerformed this anonymous_)
    pure anonymous_

anonymousColorAtActionScriptConditionJPanel1_actionPerformed (this :: ColorAtActionScriptConditionJPanel) (anonymous_ :: ActionListener.ActionListener) (evt :: ActionEvent.ActionEvent) = ( do
                Control.Monad.void (ColorAtActionScriptConditionJPanel.colorAtActionJButtonActionPerformed this evt)
                pure ()
 ) :: IO (())

