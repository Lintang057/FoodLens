import numpy as np
import matplotlib.pyplot as plt  # untuk grafik

# =========================
# 1. DATABASE GIZI
# =========================
food_db = {
    "nasi": {"protein": 2.7, "lemak": 0.3, "karbo": 28},
    "ayam": {"protein": 27, "lemak": 14, "karbo": 0},
    "telur": {"protein": 13, "lemak": 11, "karbo": 1},
    "bayam": {"protein": 2.9, "lemak": 0.4, "karbo": 3.6}
}

# =========================
# 2. DATA MENU
# =========================
menus = [
    {"nasi":100, "ayam":40, "telur":0,  "bayam":40},   # layak
    {"nasi":120, "ayam":30, "telur":0,  "bayam":30},   # layak
    {"nasi":100, "ayam":70, "telur":55, "bayam":60},   # tidak
    {"nasi":210, "ayam":100,"telur":55, "bayam":80},    # tidak
    {"nasi":10, "ayam":10,"telur":54, "bayam":800}    # tidak
]


# =========================
# 3. LABEL
# =========================
Y = np.array([[1], [1], [0], [0], [1]])

# =========================
# 4. FUNGSI HITUNG GIZI
# =========================
def hitung_gizi(menu):
    total_p, total_l, total_k = 0, 0, 0
    
    for item, berat in menu.items():
        data = food_db[item]
        total_p += data["protein"] * berat / 100
        total_l += data["lemak"] * berat / 100
        total_k += data["karbo"] * berat / 100
    
    energi = (5 * total_p) + (9 * total_l) + (5 * total_k)
    
    return total_p, total_l, total_k, energi

# =========================
# 5. PROSES DATA
# =========================
X = []

energi_list = []
protein_list = []

std_protein = 20
std_energi = 400

for i, menu in enumerate(menus):
    p, l, k, e = hitung_gizi(menu)
    
    # DEFISIT
    def_p = std_protein - p
    def_e = std_energi - e
    
    X.append([def_p, def_e])
    
    energi_list.append(e)
    protein_list.append(p)
    
    print(f"\n=== ANAK {i+1} ===")
    print(f"Protein : {p:.2f} g")
    print(f"Energi  : {e:.2f} kkal")
    
    print("Status:")
    if e < 400:
        print("- Energi kurang ⚠️")
    else:
        print("- Energi cukup ✅")

# matrix
X = np.array(X)

# =========================
# 6. MODEL
# =========================
def sigmoid(z):
    return 1 / (1 + np.exp(-z))

W = np.array([
    [0.1],
    [0.01]
])

b = 0

Z = np.dot(X, W) + b
P = sigmoid(Z)

# =========================
# 7. HASIL PREDIKSI
# =========================
print("\n=== HASIL PREDIKSI MBG ===")

prob_list = P.flatten()

for i, prob in enumerate(prob_list):
    print(f"Anak {i+1}: {prob:.2f}")
    
    if prob >= 0.5:
        print("👉 Layak MBG ✅")
    else:
        print("👉 Tidak prioritas ❌")

# =========================
# 8. LOSS
# =========================
loss = -np.mean(Y * np.log(P + 1e-9) + (1 - Y) * np.log(1 - P + 1e-9))
print("\nLoss:", round(loss, 4))

# =========================
# 9. GRAFIK
# =========================

anak = ["Anak1","Anak2","Anak3","Anak4"]

# 🔹 Energi
plt.figure()
plt.bar(anak, energi_list)
plt.axhline(y=400)  # garis standar
plt.title("Energi per Anak")
plt.xlabel("Anak")
plt.ylabel("kkal")
plt.show()

# 🔹 Protein
plt.figure()
plt.bar(anak, protein_list)
plt.axhline(y=20)
plt.title("Protein per Anak")
plt.xlabel("Anak")
plt.ylabel("gram")
plt.show()

# 🔹 Probabilitas
plt.figure()
plt.bar(anak, prob_list)
plt.axhline(y=0.5)
plt.title("Probabilitas Kelayakan MBG")
plt.xlabel("Anak")
plt.ylabel("Probabilitas")
plt.show()