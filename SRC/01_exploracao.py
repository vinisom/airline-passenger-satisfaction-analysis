# %%

import pandas as pd

# %%
import os

os.getcwd()

# %%
df_train = pd.read_csv("../DATA/RAW/train.csv")

# %%

df_train

# %%
df_test = pd.read_csv("../DATA/RAW/test.csv")
df_test

# %%

df_train.head()

# %%
df_train.shape

# %%

df_test.shape

# %%

df_train.columns

# %%

df_test.columns

# %%
df_train.columns.equals(df_test.columns)

# %%
df_train.info()

# %%

df_test.info()

# %%
df_test.info()
# %%
df_train.isna().sum()

# %%

df_train.isna().sum() / len(df_train) * 100


# %%
df_test.isna().sum()
# %%

df_train[df_train['Arrival Delay in Minutes'].isna()]

# %%
df_ausentes = df_train[df_train['Arrival Delay in Minutes'].isna()]

# %%
df_ausentes['satisfaction'].value_counts()

# %%

df_train['satisfaction'].value_counts()

# %%

# %%
df_train['satisfaction'].value_counts(normalize=True) * 100

# %%

df_ausentes['Class'].value_counts()

# %%
df_train['Class'].value_counts()

# %%
df_ausentes['Class'].value_counts() / df_train['Class'].value_counts() * 100
# %%
df_train.duplicated().sum()

# %%
df_test.duplicated().sum()

# %%
df_train['id'].duplicated().sum()

# %%
df_test['id'].duplicated().sum()

# %%
df_train['id'].isin(df_test['id']).sum()

# %%
df = pd.concat([df_train, df_test], ignore_index=True)
# %%

df.shape

# %%
df = df.drop(columns=['Unnamed: 0'])

# %%
df.shape

# %%
df.columns = (
    df.columns
    .str.strip()
    .str.lower()
    .str.replace(r'[^a-z0-9]+', '_', regex=True)
    .str.strip('_')
)

# %%
df.shape

# %%
df.isna().sum()

# %%
df['id'].duplicated().sum()

# %%
df.select_dtypes(include='object').nunique()

# %%
df.select_dtypes(include='object').apply(lambda x: x.unique())

# %%
df.describe().T

# %%
df.to_csv(
    "../DATA/PROCESSED/airline_satisfaction_clean.csv",
    index=False
)
# %%
